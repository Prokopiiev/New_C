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

/* Статистика по одному месяцу (строка таблицы вывода) */
typedef struct {
    int year;    /* год */
    int month;   /* месяц, 1..12 */
    long sum;    /* сумма показаний */
    int count;   /* NuValue: количество корректных показаний */
    int errors;  /* ErValue: количество строк с ошибками за месяц */
    int min_t;   /* MonthMin */
    int max_t;   /* MonthMax */
} MonthStat;

/*
 * Разобрать одну строку csv формата:
 *   YEAR;MONTH;DAY;HOUR;MINUTE;TEMPERATURE
 * Результат записывается в out.
 * Возвращает 0, если строка корректна, и -1, если формат нарушен.
 */
int temp_parse_line(const char *line, TempReading *out);

/*
 * Не строго выделить из строки год и месяц (для привязки ошибки к месяцу).
 * Возвращает 0, если год и месяц распознаны, иначе -1.
 */
int temp_extract_ym(const char *line, int *year, int *month);

/*
 * Прочитать csv-файл, заполнить динамический массив корректных показаний
 * и массив помесячной статистики MonthStat (сортировка: год, месяц).
 * Некорректные строки пропускаются, о каждой выводится сообщение
 * с номером строки файла; если при этом удалось распознать год и месяц,
 * ошибка учитывается в ErValue соответствующего месяца.
 * При успехе *readings и *stats указывают на выделенные массивы
 * (владение передается вызывающему).
 * Возвращает количество прочитанных корректных записей или -1 при ошибке.
 */
int temp_load_file(const char *filename,
                   TempReading **readings, size_t *count,
                   MonthStat **stats, size_t *stats_count);

/*
 * Вывести статистику в табличном формате:
 *   # Year Month NuValue ErValue MonthAvg MonthMax MonthMin
 * Если month в диапазоне 1..12 — выводится только строка за этот месяц,
 * если month == 0 — все месяцы и итоговая строка за год:
 *   Year statistic: average is %.2f, max is %d, min is %d
 */
void temp_print_stats(const MonthStat *stats, size_t stats_count, int month);

/* Вывести описание приложения и список ключей командной строки */
void temp_print_help(const char *progname);

#endif /* TEMP_FUNCTIONS_H */