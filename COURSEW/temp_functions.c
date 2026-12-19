#define _POSIX_C_SOURCE 200809L

#include "temp_functions.h"

#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX_LINE 256
#define FIELDS 6

/*
 * Проверка, что строка состоит ровно из n символов-цифр.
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

/*
 * Разбить строку line на поля по ';' (максимум max_fields полей).
 * Буфер work должен быть передан вызывающим и жить до использования полей.
 * Возвращает число полей или -1, если полей меньше двух / строка длинная.
 */
static int split_fields(const char *line, char *work, char *fields[],
                        int max_fields)
{
    char *saveptr = NULL;
    char *ptr;
    int n = 0;

    if (strlen(line) >= MAX_LINE) {
        return -1; /* строка слишком длинная */
    }
    strcpy(work, line);
    rtrim(work);

    ptr = strtok_r(work, ";", &saveptr);
    if (ptr == NULL) {
        return -1;
    }
    fields[n++] = ptr;
    while (n < max_fields) {
        ptr = strtok_r(NULL, ";", &saveptr);
        if (ptr == NULL) {
            break;
        }
        fields[n++] = ptr;
    }
    return n;
}

int temp_parse_line(const char *line, TempReading *out)
{
    char work[MAX_LINE];
    char *fields[FIELDS + 1];
    int nfields;
    int year, month, day, hour, minute, temperature;

    fields[FIELDS] = NULL;
    nfields = split_fields(line, work, fields, FIELDS + 1);
    if (nfields < FIELDS) {
        return -1; /* не хватает полей */
    }
    if (fields[FIELDS] != NULL) {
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

int temp_extract_ym(const char *line, int *year, int *month)
{
    char work[MAX_LINE];
    char *fields[FIELDS];
    int nfields;

    nfields = split_fields(line, work, fields, 2);
    if (nfields < 2) {
        return -1;
    }
    if (!is_exact_digits(fields[0], 4)) {
        return -1;
    }
    if (!is_exact_digits(fields[1], 2)) {
        return -1;
    }
    *year = atoi(fields[0]);
    *month = atoi(fields[1]);
    if (*month < 1 || *month > 12) {
        return -1;
    }
    return 0;
}

/* Найти (или создать) запись статистики для года/месяца */
static MonthStat *find_or_add_stat(MonthStat **stats, size_t *count,
                                   int year, int month)
{
    size_t i;

    for (i = 0; i < *count; i++) {
        if ((*stats)[i].year == year && (*stats)[i].month == month) {
            return &(*stats)[i];
        }
    }
    {
        MonthStat *bigger = realloc(*stats, (*count + 1) * sizeof(MonthStat));

        if (bigger == NULL) {
            return NULL;
        }
        *stats = bigger;
        (*stats)[*count].year = year;
        (*stats)[*count].month = month;
        (*stats)[*count].sum = 0;
        (*stats)[*count].count = 0;
        (*stats)[*count].errors = 0;
        (*stats)[*count].min_t = 0;
        (*stats)[*count].max_t = 0;
        *count += 1;
        return &(*stats)[*count - 1];
    }
}

/* Сортировка вставками по (год, месяц) */
static void sort_stats(MonthStat *stats, size_t count)
{
    size_t i, j;

    for (i = 1; i < count; i++) {
        MonthStat key = stats[i];
        j = i;
        while (j > 0 &&
               (stats[j - 1].year > key.year ||
                (stats[j - 1].year == key.year &&
                 stats[j - 1].month > key.month))) {
            stats[j] = stats[j - 1];
            j--;
        }
        stats[j] = key;
    }
}

int temp_load_file(const char *filename,
                   TempReading **readings, size_t *count,
                   MonthStat **stats, size_t *stats_count)
{
    FILE *file;
    char line[MAX_LINE];
    TempReading *array = NULL;
    size_t capacity = 0;
    size_t n = 0;
    size_t line_no = 0;
    TempReading current;
    MonthStat *stat_array = NULL;
    size_t stat_count = 0;
    int err_year, err_month;

    *readings = NULL;
    *count = 0;
    *stats = NULL;
    *stats_count = 0;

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
            /* Если год и месяц распознаны — учитываем ошибку за месяц */
            if (temp_extract_ym(line, &err_year, &err_month) == 0) {
                MonthStat *st = find_or_add_stat(&stat_array, &stat_count,
                                                 err_year, err_month);
                if (st != NULL) {
                    st->errors++;
                }
            }
            continue;
        }

        if (n == capacity) {
            TempReading *bigger;
            size_t new_capacity = (capacity == 0) ? 64 : capacity * 2;

            bigger = realloc(array, new_capacity * sizeof(TempReading));
            if (bigger == NULL) {
                fprintf(stderr, "Ошибка: не хватает памяти\n");
                free(array);
                free(stat_array);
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

    /* Заполняем статистику по корректным показаниям */
    for (size_t i = 0; i < n; i++) {
        MonthStat *st = find_or_add_stat(&stat_array, &stat_count,
                                         array[i].year, array[i].month);
        if (st == NULL) {
            fprintf(stderr, "Ошибка: не хватает памяти\n");
            free(array);
            return -1;
        }
        st->sum += array[i].temperature;
        st->count++;
        if (st->count == 1 || array[i].temperature < st->min_t) {
            st->min_t = array[i].temperature;
        }
        if (st->count == 1 || array[i].temperature > st->max_t) {
            st->max_t = array[i].temperature;
        }
    }

    sort_stats(stat_array, stat_count);

    *readings = array;
    *count = n;
    *stats = stat_array;
    *stats_count = stat_count;
    return (int)n;
}

void temp_print_stats(const MonthStat *stats, size_t stats_count, int month)
{
    size_t i;
    double avg_sum = 0.0;
    int max_t, min_t;

    if (stats_count == 0) {
        printf("Нет данных для вывода статистики\n");
        return;
    }

    printf("  # Year Month NuValue ErValue MonthAvg MonthMax MonthMin\n");

    if (month > 0) {
        /* Только указанный месяц */
        int found = 0;

        for (i = 0; i < stats_count; i++) {
            if (stats[i].month == month) {
                printf(" %2zu %4d %5d %7d %7d %8ld %8d %8d\n",
                       i, stats[i].year, stats[i].month,
                       stats[i].count, stats[i].errors,
                       stats[i].sum / stats[i].count,
                       stats[i].max_t, stats[i].min_t);
                found = 1;
            }
        }
        if (!found) {
            fprintf(stderr, "Нет данных за %d месяц\n", month);
        }
        return;
    }

    /* Все месяцы */
    for (i = 0; i < stats_count; i++) {
        printf(" %2zu %4d %5d %7d %7d %8ld %8d %8d\n",
               i, stats[i].year, stats[i].month,
               stats[i].count, stats[i].errors,
               stats[i].sum / stats[i].count,
               stats[i].max_t, stats[i].min_t);
        avg_sum += (double)(stats[i].sum / stats[i].count);
    }

    /* Итог за год: среднее по месячным средним, макс/мин по месяцам */
    max_t = stats[0].max_t;
    min_t = stats[0].min_t;
    for (i = 1; i < stats_count; i++) {
        if (stats[i].max_t > max_t) {
            max_t = stats[i].max_t;
        }
        if (stats[i].min_t < min_t) {
            min_t = stats[i].min_t;
        }
    }
    printf("Year statistic: average is %.2f, max is %d, min is %d\n",
           avg_sum / (double)stats_count, max_t, min_t);
}

void temp_print_help(const char *progname)
{
    printf("Использование: %s -f <filename.csv> [-m <номер месяца>]\n\n",
           progname);
    printf("Консольное приложение \"Статистика температуры\".\n");
    printf("Читает csv-файл показаний датчика температуры формата:\n");
    printf("  YEAR;MONTH;DAY;HOUR;MINUTE;TEMPERATURE\n");
    printf("  dddd;mm;dd;hh;mm;temperature\n");
    printf("и выводит таблицу статистики по месяцам\n");
    printf("(NuValue, ErValue, MonthAvg, MonthMax, MonthMin)\n");
    printf("и итоговую строку за год.\n\n");
    printf("Поддерживаемые ключи:\n");
    printf("  -h                  вывод этого справочного сообщения;\n");
    printf("  -f <filename.csv>   входной csv-файл для обработки;\n");
    printf("  -m <номер месяца>   вывести статистику только за указанный\n");
    printf("                      месяц (1..12).\n\n");
    printf("Строки файла, не соответствующие формату, пропускаются;\n");
    printf("для каждой выводится номер строки с ошибкой.\n");
}