#ifndef TEMP_FUNCTIONS_H
#define TEMP_FUNCTIONS_H

#include <stddef.h>

/* Одно показание датчика температуры */
typedef struct {
    int year;        /* год, 4 цифры */
    int month;       /* месяц, 1..12 */
    int day;         /* день, 1..31 */
    int hour;        /* час, 0..23 */
    int minute;      /* минута, 0..59 */
    int temperature; /* температура, -99..99 */
} TempReading;

/*
 * Разобрать одну строку csv формата:
 *   YEAR;MONTH;DAY;HOUR;MINUTE;TEMPERATURE
 * Результат записывается в out.
 * Возвращает 0, если строка корректна, и -1, если формат нарушен.
 */
int temp_parse_line(const char *line, TempReading *out);

/*
 * Прочитать csv-файл и заполнить динамический массив показаний.
 * Некорректные строки пропускаются, о каждой выводится сообщение
 * с номером строки файла. Массив realloc'ируется по мере чтения
 * (при успехе *readings указывает на массив, владение передается вызывающему).
 * Возвращает количество прочитанных корректных записей,
 * или -1, если файл не удалось открыть.
 */
int temp_load_file(const char *filename, TempReading **readings, size_t *count);

/*
 * Вывести статистику: среднемесячная, минимальная и максимальная
 * температура. Если month в диапазоне 1..12 — выводится статистика
 * только за этот месяц, если month == 0 — статистика по всем месяцам
 * и за год в целом.
 */
void temp_print_stats(const TempReading *readings, size_t count, int month);

/* Вывести описание приложения и список ключей командной строки */
void temp_print_help(const char *progname);

#endif /* TEMP_FUNCTIONS_H */