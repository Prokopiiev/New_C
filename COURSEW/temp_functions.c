#define _POSIX_C_SOURCE 200809L

#include "temp_functions.h"

#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX_LINE 256
#define FIELDS 6

/*
 * Проверка, что строка представляет собой ровно n Digit-символов
 * (допускаются ведущие/хвостовые пробелы уже снятые вызывающим кодом).
 */
static int is_exact_digits(const char *s, size_t n)
{
    size_t i;

    if (strlen(s) != n) {
        return 0;
    }
    for (i = 0; i < n; i++) {
        if (!isdigit((unsigned char)s[i])) {
            return 0;
        }
    }
    return 1;
}

/* Убрать завершающие пробелы, \\r, \\n (обрезка справа "на месте") */
static void rtrim(char *s)
{
    size_t len = strlen(s);

    while (len > 0 &&
           (isspace((unsigned char)s[len - 1]) || s[len - 1] == '\r')) {
        s[--len] = '\0';
    }
}

int temp_parse_line(const char *line, TempReading *out)
{
    char work[MAX_LINE];
    char *fields[FIELDS];
    char *ptr;
    char *saveptr = NULL;
    int i;
    int year, month, day, hour, minute, temperature;

    if (strlen(line) >= MAX_LINE) {
        return -1; /* строка слишком длинная */
    }
    strcpy(work, line);
    rtrim(work);

    /* Разделение по ';' (максимум 6 полей) */
    ptr = strtok_r(work, ";", &saveptr);
    if (ptr == NULL) {
        return -1;
    }
    fields[0] = ptr;
    for (i = 1; i < FIELDS; i++) {
        fields[i] = strtok_r(NULL, ";", &saveptr);
        if (fields[i] == NULL) {
            return -1; /* не хватает полей */
        }
    }
    if (strtok_r(NULL, ";", &saveptr) != NULL) {
        return -1; /* слишком много полей */
    }

    /* Поле 1: год, ровно 4 цифры */
    if (!is_exact_digits(fields[0], 4)) {
        return -1;
    }
    year = atoi(fields[0]);

    /* Поле 2: месяц, ровно 2 цифры, 1..12 */
    if (!is_exact_digits(fields[1], 2)) {
        return -1;
    }
    month = atoi(fields[1]);
    if (month < 1 || month > 12) {
        return -1;
    }

    /* Поле 3: день, ровно 2 цифры, 1..31 */
    if (!is_exact_digits(fields[2], 2)) {
        return -1;
    }
    day = atoi(fields[2]);
    if (day < 1 || day > 31) {
        return -1;
    }

    /* Поле 4: час, ровно 2 цифры, 0..23 */
    if (!is_exact_digits(fields[3], 2)) {
        return -1;
    }
    hour = atoi(fields[3]);
    if (hour > 23) {
        return -1;
    }

    /* Поле 5: минута, ровно 2 цифры, 0..59 */
    if (!is_exact_digits(fields[4], 2)) {
        return -1;
    }
    minute = atoi(fields[4]);
    if (minute > 59) {
        return -1;
    }

    /* Поле 6: температура, целое от -99 до 99 */
    {
        char *end = NULL;
        long value;

        value = strtol(fields[5], &end, 10);
        if (end == fields[5] || *end != '\0') {
            return -1; /* не число */
        }
        if (value < -99 || value > 99) {
            return -1; /* вне диапазона */
        }
        temperature = (int)value;
    }

    out->year = year;
    out->month = month;
    out->day = day;
    out->hour = hour;
    out->minute = minute;
    out->temperature = temperature;
    return 0;
}

int temp_load_file(const char *filename, TempReading **readings, size_t *count)
{
    FILE *file;
    char line[MAX_LINE];
    TempReading *array = NULL;
    size_t capacity = 0;
    size_t n = 0;
    size_t line_no = 0;
    TempReading current;

    *readings = NULL;
    *count = 0;

    file = fopen(filename, "r");
    if (file == NULL) {
        fprintf(stderr, "Ошибка: не удалось открыть файл \"%s\"\n", filename);
        return -1;
    }

    while (fgets(line, (int)sizeof(line), file) != NULL) {
        line_no++;

        if (temp_parse_line(line, &current) != 0) {
            fprintf(stderr,
                    "Ошибка: строка %zu файла \"%s\" имеет неверный формат, "
                    "строка пропущена\n", line_no, filename);
            continue;
        }

        if (n == capacity) {
            TempReading *bigger;
            size_t new_capacity = (capacity == 0) ? 64 : capacity * 2;

            bigger = realloc(array, new_capacity * sizeof(TempReading));
            if (bigger == NULL) {
                fprintf(stderr, "Ошибка: не хватает памяти\n");
                free(array);
                fclose(file);
                return -1;
            }
            array = bigger;
            capacity = new_capacity;
        }
        array[n] = current;
        n++;
    }

    fclose(file);
    *readings = array;
    *count = n;
    return (int)n;
}

/* Печать блока статистики по одному набору показаний */
static void print_block(const char *title,
                        const TempReading *readings, size_t count)
{
    int i;
    int min_t = readings[0].temperature;
    int max_t = readings[0].temperature;
    long sum = 0;

    for (i = 0; i < (int)count; i++) {
        if (readings[i].temperature < min_t) {
            min_t = readings[i].temperature;
        }
        if (readings[i].temperature > max_t) {
            max_t = readings[i].temperature;
        }
        sum += readings[i].temperature;
    }

    printf("%s\n", title);
    printf("  Средняя температура: %.2f\n", (double)sum / (double)count);
    printf("  Минимальная температура: %d\n", min_t);
    printf("  Максимальная температура: %d\n", max_t);
    printf("\n");
}

void temp_print_stats(const TempReading *readings, size_t count, int month)
{
    char title[64];
    int m;

    if (count == 0) {
        printf("Нет данных для вывода статистики\n");
        return;
    }

    if (month > 0) {
        /* Только указанный месяц */
        size_t filtered_count = 0;
        TempReading *filtered = malloc(count * sizeof(TempReading));
        size_t i;

        if (filtered == NULL) {
            fprintf(stderr, "Ошибка: не хватает памяти\n");
            return;
        }
        for (i = 0; i < count; i++) {
            if (readings[i].month == month) {
                filtered[filtered_count++] = readings[i];
            }
        }
        if (filtered_count == 0) {
            printf("Нет данных за %d месяц\n", month);
        } else {
            sprintf(title, "Статистика за %d месяц:", month);
            print_block(title, filtered, filtered_count);
        }
        free(filtered);
        return;
    }

    /* По всем месяцам и за год */
    for (m = 1; m <= 12; m++) {
        size_t filtered_count = 0;
        size_t i;

        for (i = 0; i < count; i++) {
            if (readings[i].month == m) {
                filtered_count++;
            }
        }
        if (filtered_count > 0) {
            TempReading *filtered = malloc(filtered_count * sizeof(TempReading));
            size_t j = 0;

            if (filtered == NULL) {
                fprintf(stderr, "Ошибка: не хватает памяти\n");
                return;
            }
            for (i = 0; i < count; i++) {
                if (readings[i].month == m) {
                    filtered[j++] = readings[i];
                }
            }
            sprintf(title, "Статистика за %d месяц:", m);
            print_block(title, filtered, filtered_count);
            free(filtered);
        }
    }

    print_block("Статистика за год:", readings, count);
}

void temp_print_help(const char *progname)
{
    printf("Использование: %s -f <filename.csv> [-m <номер месяца>]\n\n",
           progname);
    printf("Консольное приложение \"Статистика температуры\".\n");
    printf("Читает csv-файл показаний датчика температуры формата:\n");
    printf("  YEAR;MONTH;DAY;HOUR;MINUTE;TEMPERATURE\n");
    printf("  dddd;mm;dd;hh;mm;temperature\n");
    printf("и выводит среднемесячную, минимальную и максимальную\n");
    printf("температуру по каждому месяцу, а также за год в целом.\n\n");
    printf("Поддерживаемые ключи:\n");
    printf("  -h                  вывод этого справочного сообщения;\n");
    printf("  -f <filename.csv>   входной csv-файл для обработки;\n");
    printf("  -m <номер месяца>   вывести статистику только за указанный\n");
    printf("                      месяц (1..12).\n\n");
    printf("Строки файла, не соответствующие формату, пропускаются;\n");
    printf("для каждой выводится номер строки с ошибкой.\n");
}