CC = gcc
CFLAGS = -g -std=c99 -Wall

all: tempstat.exe

tempstat.exe: main.o temp_functions.o
	$(CC) -o $@ main.o temp_functions.o

main.o: main.c temp_functions.h
	$(CC) -g -std=c99 -Wall -E main.c -o main.i
	$(CC) -g -std=c99 -Wall -S main.i -o main.s
	$(CC) -g -std=c99 -Wall -g3 -c main.c

temp_functions.o: temp_functions.c temp_functions.h
	$(CC) -g -std=c99 -Wall -E temp_functions.c -o temp_functions.i
	$(CC) -g -std=c99 -Wall -S temp_functions.i -o temp_functions.s
	$(CC) -g -std=c99 -Wall -g3 -c temp_functions.c

clean:
	-del /Q *.i *.s *.o *.exe