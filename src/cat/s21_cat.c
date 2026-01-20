#include "s21_cat.h"

#include <stdio.h>

#include "fileio.h"
#include "options.h"

int main(int argc, char* argv[]) {
  int error = 0;
  if (argc < 2) {
    printf("Использование: %s [ОПЦИИ] [ФАЙЛЫ...]\n", argv[0]);
    printf("Используйте %s --help для справки\n", argv[0]);
    error = 1;
  }

  int option_b = 0, option_e = 0, option_n = 0, option_s = 0;
  int option_t = 0, option_v = 0, option_E = 0, option_index = 0,
      optind_from_fun = 0;
  int c;

  choice_option(&c, argc, argv, &option_b, &option_e, &option_n, &option_s,
                &option_t, &option_v, &option_E, &option_index,
                &optind_from_fun);

  if (option_b && option_n) {
    option_n = 0;
  }

  if (optind_from_fun >= argc) {
    printf("Ошибка: не указаны файлы для обработки\n");
    printf("Использование: %s [ОПЦИИ] [ФАЙЛЫ...]\n", argv[0]);
    error = 1;
  }

  int line_number = 1;
  int counter = 0;
  int start_of_line = 1;
  int current_line_empty = 1;
  if (!error) {
    for (int i = optind_from_fun; i < argc; i++) {
      int last_was_cr = 0;
      File_io(i, argv, &option_b, &option_e, &option_n, &option_s, &option_t,
              &option_v, &option_E, &start_of_line, &last_was_cr,
              &current_line_empty, &counter, &line_number);
    }
  }
  return 0;
}
