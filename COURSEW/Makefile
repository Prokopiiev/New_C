CC = gcc
CFLAGS = -Wall -Wextra -std=c99 -O2
TARGET = tempstat

all: $(TARGET)

$(TARGET): main.o temp_functions.o
	$(CC) $(CFLAGS) -o $@ main.o temp_functions.o

main.o: main.c temp_functions.h
	$(CC) $(CFLAGS) -c main.c

temp_functions.o: temp_functions.c temp_functions.h
	$(CC) $(CFLAGS) -c temp_functions.c

clean:
	-del /Q *.o $(TARGET).exe