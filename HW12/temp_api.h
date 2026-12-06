/* temp_api.h — прототипы всех функций приложения «Температура».
   Здесь же описан структурный тип одной записи наблюдения. */

#ifndef TEMP_API_H
#define TEMP_API_H

#define TEMP_MAX 512        /* максимальный размер массива записей */
#define TEMP_LOW (-99)      /* нижняя граница температуры по заданию */
#define TEMP_HIGH 99        /* верхняя граница температуры по заданию */
#define TEMP_NONE (-100)    /* «данных нет»: значение вне диапазона температуры */

/* Одна запись: дата, время и температура.
   Имена полей — как в задании (dddd, mm, dd, hh).
   Минуты названы mint: два поля с именем mm в одной структуре
   существовать не могут, а месяц по заданию — строка из 2 символов. */
typedef struct
{
    int dddd;         /* год, 4 цифры: 2024 */
    char mm[3];       /* месяц, 2 символа: "01".."12" (+ служебный \0) */
    int dd;           /* день, 2 цифры: 1..31 */
    int hh;           /* часы, 2 цифры: 0..23 */
    int mint;         /* минуты, 2 цифры: 0..59 */
    int temperature;  /* целое число от -99 до 99 */
} Temperature;

/* ---- ввод и проверка одной записи ---- */
int read_record(Temperature *rec);
int is_valid_record(const Temperature *rec);
int month_number(const Temperature *rec);

/* ---- статистика за месяц ---- */
int month_count(const Temperature data[], int n, int month);
double month_average(const Temperature data[], int n, int month);
int month_min(const Temperature data[], int n, int month);
int month_max(const Temperature data[], int n, int month);

/* ---- статистика за год ---- */
double year_average(const Temperature data[], int n);
int year_min(const Temperature data[], int n);
int year_max(const Temperature data[], int n);

/* ---- работа с массивом: добавление, удаление, сортировка ---- */
int add_record(Temperature data[], int *n, const Temperature *rec);
int delete_record(Temperature data[], int *n, int number); /* номер с 1 */
void sort_records(Temperature data[], int n);              /* по дате и времени */

/* ---- создание массива структур из CSV-файла ---- */
int load_csv(const char *path, Temperature data[], int max_n, int *n);

/* ---- вывод ---- */
void print_help(const char *prog_name);
void print_record(const Temperature *rec);
void print_all(const Temperature data[], int n);
void print_month_stats(const Temperature data[], int n, int month);
void print_year_stats(const Temperature data[], int n);

/* ---- учебные (пример) данные ---- */
int fill_sample_data(Temperature data[], int max_n);

#endif /* TEMP_API_H */
