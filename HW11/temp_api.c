/* temp_api.c — реализации функций, объявленных в temp_api.h. */

#include <stdio.h>
#include "temp_api.h"

/* ---- служебные функции ---- */

/* Месяц из строки mm: "07" -> 7. Если месяц некорректный -> 0. */
int month_number(const Temperature *rec)
{
    int m = 0;

    if (rec->mm[0] >= '0' && rec->mm[0] <= '9' &&
        rec->mm[1] >= '0' && rec->mm[1] <= '9')
    {
        m = (rec->mm[0] - '0') * 10 + (rec->mm[1] - '0');
    }
    if (m < 1 || m > 12)
    {
        return 0;
    }
    return m;
}

/* Запись поле -> корректная строка месяца, например 5 -> "05". */
static void set_month(Temperature *rec, int month)
{
    rec->mm[0] = (char)('0' + month / 10);
    rec->mm[1] = (char)('0' + month % 10);
    rec->mm[2] = '\0';
}

/* Проверка всех полей записи. 1 = корректно, 0 = ошибка. */
int is_valid_record(const Temperature *rec)
{
    if (rec->dddd < 1000 || rec->dddd > 9999)
    {
        return 0;               /* год — 4 цифры */
    }
    if (month_number(rec) == 0)
    {
        return 0;               /* месяц — две цифры от 01 до 12 */
    }
    if (rec->dd < 1 || rec->dd > 31)
    {
        return 0;
    }
    if (rec->hh < 0 || rec->hh > 23)
    {
        return 0;
    }
    if (rec->mint < 0 || rec->mint > 59)
    {
        return 0;
    }
    if (rec->temperature < TEMP_LOW || rec->temperature > TEMP_HIGH)
    {
        return 0;               /* температура вне -99..99 */
    }
    return 1;
}

/* Ввод одной записи с клавиатуры. 1 = запись принята, 0 = отказ. */
int read_record(Temperature *rec)
{
    int ok = 0;

    printf("Год (4 цифры, например 2024): ");
    ok += (scanf("%d", &rec->dddd) == 1);

    printf("Месяц (2 цифры, например 03): ");
    ok += (scanf("%2s", rec->mm) == 1);

    printf("День (1..31): ");
    ok += (scanf("%d", &rec->dd) == 1);

    printf("Часы (0..23): ");
    ok += (scanf("%d", &rec->hh) == 1);

    printf("Минуты (0..59): ");
    ok += (scanf("%d", &rec->mint) == 1);

    printf("Температура (-99..99): ");
    ok += (scanf("%d", &rec->temperature) == 1);

    if (ok != 6)
    {
        return 0;               /* что-то из шести полей не прочиталось */
    }
    return is_valid_record(rec);
}

/* ---- статистика за месяц ---- */

/* Сколько записей относится к месяцу (month = 1..12). */
int month_count(const Temperature data[], int n, int month)
{
    int i;
    int cnt = 0;

    for (i = 0; i < n; i++)
    {
        if (month_number(&data[i]) == month)
        {
            cnt++;
        }
    }
    return cnt;
}

/* Среднемесячная температура. Если записей нет — возвращаем 0.0. */
double month_average(const Temperature data[], int n, int month)
{
    int i;
    int cnt = 0;
    double sum = 0.0;

    for (i = 0; i < n; i++)
    {
        if (month_number(&data[i]) == month)
        {
            sum += data[i].temperature;
            cnt++;
        }
    }
    if (cnt == 0)
    {
        return 0.0;
    }
    return sum / cnt;           /* sum уже double — деление дробное */
}

/* Минимальная температура месяца. Если записей нет — TEMP_NONE. */
int month_min(const Temperature data[], int n, int month)
{
    int i;
    int best = TEMP_NONE;
    int found = 0;

    for (i = 0; i < n; i++)
    {
        if (month_number(&data[i]) == month)
        {
            if (!found || data[i].temperature < best)
            {
                best = data[i].temperature;
                found = 1;
            }
        }
    }
    return best;
}

/* Максимальная температура месяца. Если записей нет — TEMP_NONE. */
int month_max(const Temperature data[], int n, int month)
{
    int i;
    int best = TEMP_NONE;
    int found = 0;

    for (i = 0; i < n; i++)
    {
        if (month_number(&data[i]) == month)
        {
            if (!found || data[i].temperature > best)
            {
                best = data[i].temperature;
                found = 1;
            }
        }
    }
    return best;
}

/* ---- статистика за год (по всем записям массива) ---- */

double year_average(const Temperature data[], int n)
{
    int i;
    double sum = 0.0;

    if (n <= 0)
    {
        return 0.0;
    }
    for (i = 0; i < n; i++)
    {
        sum += data[i].temperature;
    }
    return sum / n;
}

int year_min(const Temperature data[], int n)
{
    int i;
    int best = TEMP_NONE;
    int found = 0;

    for (i = 0; i < n; i++)
    {
        if (!found || data[i].temperature < best)
        {
            best = data[i].temperature;
            found = 1;
        }
    }
    return best;                /* при n == 0 вернётся TEMP_NONE */
}

int year_max(const Temperature data[], int n)
{
    int i;
    int best = TEMP_NONE;
    int found = 0;

    for (i = 0; i < n; i++)
    {
        if (!found || data[i].temperature > best)
        {
            best = data[i].temperature;
            found = 1;
        }
    }
    return best;                /* при n == 0 вернётся TEMP_NONE */
}

/* ---- вывод ---- */

void print_record(const Temperature *rec)
{
    printf("%04d-%s-%02d %02d:%02d   t = %d\n",
           rec->dddd, rec->mm, rec->dd, rec->hh, rec->mint, rec->temperature);
}

void print_all(const Temperature data[], int n)
{
    int i;

    if (n == 0)
    {
        printf("Массив пуст: добавьте запись или загрузите пример.\n");
        return;
    }
    printf("Всего записей: %d\n", n);
    for (i = 0; i < n; i++)
    {
        printf("  %2d) ", i + 1);
        print_record(&data[i]);
    }
}

void print_month_stats(const Temperature data[], int n, int month)
{
    int cnt;
    int tmin;
    int tmax;

    if (month < 1 || month > 12)
    {
        printf("Месяц должен быть от 1 до 12.\n");
        return;
    }
    cnt = month_count(data, n, month);
    if (cnt == 0)
    {
        printf("Записей за %02d месяц нет.\n", month);
        return;
    }
    tmin = month_min(data, n, month);
    tmax = month_max(data, n, month);

    printf("--- Статистика за %02d месяц ---\n", month);
    printf("Записей:                 %d\n", cnt);
    printf("Среднемесячная t:        %.2f\n", month_average(data, n, month));
    printf("Минимальная t в месяце:  %d\n", tmin);
    printf("Максимальная t в месяце: %d\n", tmax);
}

void print_year_stats(const Temperature data[], int n)
{
    if (n == 0)
    {
        printf("Нет ни одной записи — статистика за год невозможна.\n");
        return;
    }
    printf("--- Статистика за год (%d записей) ---\n", n);
    printf("Среднегодовая t:  %.2f\n", year_average(data, n));
    printf("Минимальная t:    %d\n", year_min(data, n));
    printf("Максимальная t:   %d\n", year_max(data, n));
}

/* ---- учебные данные: 24 записи за 2024 год ---- */
int fill_sample_data(Temperature data[], int max_n)
{
    /* Средние температуры по месяцам (условно, как в среднем по России). */
    static const int avg[12] = {-7, -6, -1, 5, 12, 17, 19, 17, 11, 5, -2, -6};
    int n = 0;
    int month;

    for (month = 1; month <= 12; month++)
    {
        int base = avg[month - 1];
        int k;

        /* Две записи на месяц: утро холоднее, вечер теплее. */
        for (k = 0; k < 2; k++)
        {
            if (n >= max_n)
            {
                return n;       /* массив заполнен */
            }
            data[n].dddd = 2024;
            set_month(&data[n], month);
            data[n].dd = (k == 0) ? 10 : 20;
            data[n].hh = (k == 0) ? 8 : 20;
            data[n].mint = 30;
            data[n].temperature = (k == 0) ? base - 3 : base + 4;
            if (!is_valid_record(&data[n]))
            {
                printf("Учебная запись %d некорректна — пропущена.\n", n + 1);
                continue;
            }
            n++;
        }
    }
    return n;
}
