GCC = gcc -Wall -Wextra -Werror -std=c11 -D_GNU_SOURCE

all: s21_grep

test_grep: test_grep.sh
	bash test_grep.sh

s21_grep: s21_grep.o fileio.o options.o
	$(GCC) s21_grep.o fileio.o options.o -o s21_grep

s21_grep.o: s21_grep.c s21_grep.h options.h
	$(GCC) -c s21_grep.c -o s21_grep.o

fileio.o: fileio.c s21_grep.h options.h
	$(GCC) -c fileio.c -o fileio.o

options.o: options.c s21_grep.h
	$(GCC) -c options.c -o options.o

clean:
	rm -rf *.o s21_grep

rebuild: clean all

.PHONY: all clean rebuild
