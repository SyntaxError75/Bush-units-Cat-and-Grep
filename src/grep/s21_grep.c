#include "s21_grep.h"

#include "fileio.h"
#include "options.h"

int main(int argc, char *argv[]) {
  grep_options options = {0};
  options.patterns = NULL;
  int c;
  const char *optstring = "e:ivncl";
  int error = 0;
  while ((c = getopt(argc, argv, optstring)) != -1) {
    switch (c) {
      case 'e':
        options.e_opt = 1;
        Put_patterns(&options.patterns, optarg);
        options.count_pattern++;
        break;
      case 'i':
        options.i_opt = 1;
        break;
      case 'v':
        options.v_opt = 1;
        break;
      case 'n':
        options.n_opt = 1;
        break;
      case 'c':
        options.c_opt = 1;
        break;
      case 'l':
        options.l_opt = 1;
        break;
      case '?':
        break;
    }
  }
  if (options.patterns == NULL && optind < argc) {
    options.patterns = malloc(strlen(argv[optind]) + 1);
    strcat(options.patterns, argv[optind]);
    optind++;
  }
  if (options.patterns == NULL) {
    printf(
        "grep: option requires an argument -- \'e\'\nИспользование: grep "
        "[ПАРАМЕТР]... ШАБЛОН [ФАЙЛ]...\nПопробуйте \'grep --help\' для "
        "получения дополнительной информации.\n");
    error = 1;
  }
  for (int i = optind; i < argc; i++) {
    File_io(i, argc, argv, options, &error);
  }
  free(options.patterns);
  return 0;
}
