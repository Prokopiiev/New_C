/* main.c — консольное приложение «Температура».
   Массив структур, интерактивное меню и обработка ключей командной
   строки (-h — справка, -f — CSV-файл, -m — номер месяца).
   Все функции работы с данными — из temp_api.h. */

#include <stdio.h>
#include <string.h>
#include "temp_api.h"

/* Хранилище температур: массив структурного типа. */
static Temperature data[TEMP_MAX];
static int n_records = 0;      /* сколько записей реально занято */

static void show_menu(void)
{
    printf("\n=== Приложение «Температура» ===\n");
    printf("1 — добавить запись\n");
    printf("2 — загрузить пример данных (2024 год, 24 записи)\n");
    printf("3 — удалить запись\n");
    printf("4 — сортировать записи (по дате и времени)\n");
    printf("5 — показать все записи\n");
    printf("6 — статистика за месяц\n");
    printf("7 — статистика за год\n");
    printf("0 — выход\n");
    printf("Выбор: ");
}

/* Интерактивный режим (меню) — запускается, если ключи не заданы. */
static void interactive_mode(void)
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
            {
                Temperature rec;

                if (!read_record(&rec))
                {
                    printf("Данные некорректны — запись не добавлена.\n");
                    break;
                }
                if (add_record(data, &n_records, &rec))
                {
                    printf("Добавлено. Всего записей: %d\n", n_records);
                }
                else
                {
                    printf("Массив заполнен (%d записей).\n", TEMP_MAX);
                }
            }
            break;

        case 2:
            n_records = fill_sample_data(data, TEMP_MAX);
            printf("Загружено учебных записей: %d\n", n_records);
            break;

        case 3:
            if (n_records == 0)
            {
                printf("Массив пуст — удалять нечего.\n");
                break;
            }
            {
                int number;

                print_all(data, n_records);
                printf("Номер удаляемой записи (1..%d): ", n_records);
                if (scanf("%d", &number) != 1)
                {
                    printf("Нужно было число.\n");
                    break;
                }
                if (delete_record(data, &n_records, number))
                {
                    printf("Запись %d удалена. Осталось: %d\n",
                           number, n_records);
                }
                else
                {
                    printf("Записи с номером %d нет.\n", number);
                }
            }
            break;

        case 4:
            if (n_records == 0)
            {
                printf("Массив пуст — сортировать нечего.\n");
                break;
            }
            sort_records(data, n_records);
            printf("Записи отсортированы по дате и времени.\n");
            break;

        case 5:
            print_all(data, n_records);
            break;

        case 6:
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
            }
            break;

        case 7:
            print_year_stats(data, n_records);
            break;

        case 0:
            printf("Выход.\n");
            break;

        default:
            printf("Нет такого пункта меню.\n");
            break;
        }
    }
}

/* Обработка ключей командной строки.
   Возвращает 0 — работа выполнена (справка или обработка файла),
   1 — ошибка в ключах или во входном файле. */
static int process_arguments(int argc, char *argv[])
{
    const char *csv_path = NULL;
    int month = 0;
    int i;

    for (i = 1; i < argc; i++)
    {
        if (strcmp(argv[i], "-h") == 0)
        {
            print_help(argv[0]);
            return 0;
        }
        if (strcmp(argv[i], "-f") == 0)
        {
            if (i + 1 >= argc)
            {
                printf("Ошибка: после ключа -f нужно имя файла.\n");
                return 1;
            }
            csv_path = argv[++i];
            continue;
        }
        if (strcmp(argv[i], "-m") == 0)
        {
            if (i + 1 >= argc)
            {
                printf("Ошибка: после ключа -m нужно число 1..12.\n");
                return 1;
            }
            if (sscanf(argv[++i], "%d", &month) != 1 || month < 1 || month > 12)
            {
                printf("Ошибка: месяц должен быть числом от 1 до 12.\n");
                return 1;
            }
            continue;
        }
        printf("Неизвестный ключ: %s\n", argv[i]);
        printf("Список поддерживаемых ключей: -h\n");
        return 1;
    }

    if (csv_path == NULL)
    {
        if (month != 0)
        {
            printf("Ошибка: ключ -m работает вместе с -f — нет данных для обработки.\n");
            return 1;
        }
        interactive_mode();        /* без ключей — интерактивный режим */
        return 0;
    }

    /* Ключи -f (и, возможно, -m): обработать CSV-файл и завершиться. */
    if (!load_csv(csv_path, data, TEMP_MAX, &n_records))
    {
        printf("Ошибка: не удалось открыть файл '%s'.\n", csv_path);
        return 1;
    }
    sort_records(data, n_records);

    if (month != 0)
    {
        print_month_stats(data, n_records, month);
    }
    else
    {
        print_all(data, n_records);
        printf("\n");
        print_year_stats(data, n_records);
    }
    return 0;
}

int main(int argc, char *argv[])
{
    return process_arguments(argc, argv);
}
