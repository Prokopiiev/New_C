#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#ifdef _WIN32
#include <windows.h>
#endif

#include "temp_functions.h"

int main(int argc, char *argv[])
{
    const char *filename = NULL;
    int month = 0;
    int i;
    TempReading *readings = NULL;
    size_t count = 0;
    MonthStat *stats = NULL;
    size_t stats_count = 0;
    int loaded;

#ifdef _WIN32
    /* Выводим текст в UTF-8 независимо от кодовой страницы консоли */
    SetConsoleOutputCP(CP_UTF8);
#endif

    if (argc < 2) {
        printf("Консольное приложение \"Статистика температуры\":\n");
        printf("обработка csv-файла показаний датчика температуры.\n");
        printf("Введите ключ \"-h\" для получения списка доступных ключей\n");
        printf("и инструкций по запуску.\n");
        return 0;
    }

    for (i = 1; i < argc; i++) {
        if (strcmp(argv[i], "-h") == 0) {
            temp_print_help(argv[0]);
            return 0;
        } else if (strcmp(argv[i], "-f") == 0) {
            if (i + 1 >= argc) {
                fprintf(stderr, "Ошибка: после ключа -f не указано имя файла\n");
                return 1;
            }
            filename = argv[++i];
        } else if (strcmp(argv[i], "-m") == 0) {
            if (i + 1 >= argc) {
                fprintf(stderr, "Ошибка: после ключа -m не указан номер месяца\n");
                return 1;
            }
            i++;
            month = atoi(argv[i]);
            if (month < 1 || month > 12 || argv[i][0] == '\0') {
                fprintf(stderr,
                        "Ошибка: номер месяца \"%s\" должен быть целым числом от 1 до 12\n",
                        argv[i]);
                return 1;
            }
        } else {
            fprintf(stderr,
                    "Ошибка: неизвестный ключ \"%s\"\n", argv[i]);
            temp_print_help(argv[0]);
            return 1;
        }
    }

    if (filename == NULL) {
        fprintf(stderr, "Ошибка: не задан входной файл (ключ -f)\n");
        temp_print_help(argv[0]);
        return 1;
    }

    loaded = temp_load_file(filename, &readings, &count, &stats, &stats_count);
    if (loaded < 0) {
        return 1;
    }

    temp_print_stats(stats, stats_count, month);

    free(readings);
    free(stats);
    return 0;
}