#include "fileio.h"

void File_io(int i, int argc, char** argv, grep_options options, int* error) {
  FILE* fp = fopen(argv[i], "r");
  if (fp == NULL) {
    printf("grep: %s: No such file or directory\n", argv[i]);
    *error = 1;
  }
  char* bufer = NULL;
  size_t len_of_line = 0;
  if (!*error) {
    int line_number = 1, count_coincidences_lines = 0;
    while (getline(&bufer, &len_of_line, fp) != -1) {
      int print_line = 0;
      
        print_line = regex_option(bufer, options.patterns, options.i_opt);
       if (options.e_opt && options.i_opt) {
        print_line = i_option(bufer, options.patterns);
      } else if (options.e_opt) {
        print_line = e_option(bufer, options.patterns);
      } else if (options.i_opt) {
        print_line = i_option(bufer, options.patterns);
      }
      if (options.v_opt) {
        print_line = !print_line;
      }
      if (options.v_opt && !options.e_opt) {
        print_line = e_option(bufer, options.patterns);
        print_line = !print_line;
      }
      if (!options.v_opt && !options.e_opt && !options.i_opt &&
          !options.n_opt && !options.c_opt && !options.l_opt) {
        print_line = e_option(bufer, options.patterns);
      } 
      if ((options.c_opt || options.l_opt) && print_line) {
        count_coincidences_lines++;
      }
      if (print_line == 1 && !options.c_opt && !options.l_opt) {
        if (argc - optind > 1) {
          printf("%s:", argv[i]);
        }
        if (options.n_opt) {
          printf("%d:", line_number);
        }
        printf("%s", bufer);
        if (bufer[strlen(bufer) - 1] != '\n') {
          printf("\n");
        }
      }
      line_number++;
    }

    if (options.l_opt && count_coincidences_lines) {
      printf("%s\n", argv[i]);
    }
    if (options.c_opt && !options.l_opt) {
      if (argc - optind > 1) {
        printf("%s:%d\n", argv[i], count_coincidences_lines);
      } else {
        printf("%d\n", count_coincidences_lines);
      }
    }
    fclose(fp);
    free(bufer);
    count_coincidences_lines = 0;
  }
}
