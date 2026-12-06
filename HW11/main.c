/* main.c — консольное приложение «Температура».
   Массив структур + меню. Все функции работы с данными — из temp_api.h. */

#include <stdio.h>
#include "temp_api.h"

/* Массив структурного типа — хранилище температур. */
static Temperature data[TEMP_MAX];
static int n_records = 0;      /* сколько записей реально занято */

static void show_menu(void)
{
    printf("\n=== Приложение «Температура» ===\n");
    printf("1 — добавить запись\n");
    printf("2 — загрузить пример данных (2024 год, 24 записи)\n");
    printf("3 — статистика за месяц\n");
    printf("4 — статистика за год\n");
    printf("5 — показать все записи\n");
    printf("0 — выход\n");
    printf("Выбор: ");
}

int main(void)
{
    int choice = -1;

    while (choice != 0)
    {
        show_menu();
        if (scanf("%d", &choice) != 1)
        {
            printf("Нужно было число. Ввод остановлен, выход.\n");
            break;
        }

        switch (choice)
        {
        case 1:
            if (n_records >= TEMP_MAX)
            {
                printf("Массив заполнен (%d записей).\n", TEMP_MAX);
                break;
            }
            {
                Temperature rec;

                if (read_record(&rec))
                {
                    data[n_records] = rec;   /* копируем всю структуру */
                    n_records++;
                    printf("Добавлено. Всего записей: %d\n", n_records);
                }
                else
                {
                    printf("Данные некорректны — запись не добавлена.\n");
                }
            }
            break;

        case 2:
            n_records = fill_sample_data(data, TEMP_MAX);
            printf("Загружено учебных записей: %d\n", n_records);
            break;

        case 3:
        {
            int month;

            printf("Месяц (1..12): ");
            if (scanf("%d", &month) == 1)
            {
                print_month_stats(data, n_records, month);
            }
            else
            {
                printf("Нужно было число от 1 до 12.\n");
            }
            break;
        }

        case 4:
            print_year_stats(data, n_records);
            break;

        case 5:
            print_all(data, n_records);
            break;

        case 0:
            printf("Выход.\n");
            break;

        default:
            printf("Нет такого пункта меню.\n");
            break;
        }
    }

    return 0;
}
