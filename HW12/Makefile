# Makefile — сборка многомодульного приложения «Температура».
# Компилятор: gcc из MSYS2 (C:\msys64\ucrt64\bin\gcc.exe).
#
#   make            — собрать temp_app.exe (или mingw32-make, если make не в PATH)
#   make run        — собрать и запустить
#   make run ARGS="-f sample_2024.csv -m 7" — запустить с ключами
#   make clean      — удалить main.o temp_api.o temp_app.exe
#
# В MSYS2 доступны две утилиты make:
#   C:\msys64\usr\bin\make.exe      (работает в sh-терминале MSYS2)
#   C:\msys64\ucrt64\bin\mingw32-make.exe (обычный запуск из PowerShell/CMD)
# Обе утилиты собирают проект одинаково: make / mingw32-make / make -f Makefile.

CC     = gcc
CFLAGS = -Wall -Wextra -std=c11
TARGET = temp_app.exe
HDRS   = temp_api.h
OBJS   = main.o temp_api.o

# Оболочка make бывает разная: у mingw32-make это cmd/sh.exe (PowerShell, CMD, Geany),
# у make из MSYS2 — /bin/sh. Команды clean/run подобраны под каждую из них.
ifeq ($(SHELL),/bin/sh)
    RUN_CMD = ./$(TARGET)
    CLEAN_CMD = rm -f $(OBJS) $(TARGET)
else
    RUN_CMD = cmd /c $(TARGET)
    CLEAN_CMD = cmd /c del /Q $(OBJS) $(TARGET)
endif

all: $(TARGET)

# Линковка: .exe из двух объектных файлов (каждый модуль — отдельный .c).
$(TARGET): $(OBJS)
	$(CC) $(CFLAGS) -o $(TARGET) $(OBJS)

main.o: main.c $(HDRS)
	$(CC) $(CFLAGS) -c main.c -o main.o

temp_api.o: temp_api.c $(HDRS)
	$(CC) $(CFLAGS) -c temp_api.c -o temp_api.o

run: $(TARGET)
	$(RUN_CMD) $(ARGS)

clean:
	-$(CLEAN_CMD)

.PHONY: all run clean
