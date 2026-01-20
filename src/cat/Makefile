GCC = gcc -Wall -Wextra -Werror -std=c11 -D_GNU_SOURCE

all: s21_cat

test_cat: test_cat.sh
	bash test_cat.sh

s21_cat: s21_cat.o fileio.o options.o
	$(GCC) s21_cat.o fileio.o options.o -o s21_cat

s21_cat.o: s21_cat.c s21_cat.h options.h
	$(GCC) -c s21_cat.c -o s21_cat.o

fileio.o: fileio.c s21_cat.h options.h
	$(GCC) -c fileio.c -o fileio.o

options.o: options.c s21_cat.h
	$(GCC) -c options.c -o options.o

clean:
	rm -rf *.o s21_cat

rebuild: clean all

.PHONY: all clean rebuild
