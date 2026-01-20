#include "fileio.h"

#include <stdio.h>
#include <stdlib.h>

#include "options.h"

void File_io(int i, char** argv, const int* option_b, const int* option_e,
             const int* option_n, const int* option_s, const int* option_t,
             const int* option_v, const int* option_E, int* start_of_line,
             int* last_was_cr, int* current_line_empty, int* counter,
             int* line_number) {
  FILE* fp = fopen(argv[i], "r");
  if (fp == NULL) {
    printf("Ошибка: не удалось открыть файл '%s'\n", argv[i]);
    return;
  }

  int charic;
  int printed = 0, consecutive_newlines = 0;
  // int need_output = 1;

  if (*option_s) {
    first_skips(fp, &charic, &consecutive_newlines, option_n, option_b,
                start_of_line, line_number, option_e, option_E, &printed,
                last_was_cr);
  }

  while ((charic = fgetc(fp)) != EOF) {
    int need_output = 1;
    printed = 0;

    if (*option_s) {
      s_option(charic, &consecutive_newlines, &need_output);
      if (!need_output) continue;
    }

    if (*option_n && !*option_b) {
      n_option(start_of_line, line_number);
    }

    if (*option_b) {
      b_option(current_line_empty, charic, counter);
    }

    if (*option_t && charic == '\t') {
      t_option(&charic);
    }

    if (*option_v && !printed) {
      v_option(&charic, &printed);
    }

    if (*option_e) {
      e_option(charic);
    }

    if (*option_E && !*option_e) {
      E_option(charic, &printed, last_was_cr);
    }

    if (need_output && !printed && charic != 0) {
      putchar(charic);
    }

    if (charic == '\n') {
      if (*option_n && !*option_b) {
        *start_of_line = 1;
      }
      if (*option_b) {
        *current_line_empty = 1;
      }
    }
  }
  fclose(fp);
}

void first_skips(FILE* fp, int* charic_pf, int* consecutive_newlines,
                 const int* option_n, const int* option_b, int* start_of_line,
                 int* line_number, const int* option_e, const int* option_E,
                 int* printed, int* last_was_cr) {
  int charic;
  while ((charic = fgetc(fp)) != EOF) {
    *charic_pf = charic;

    if (charic == '\n') {
      (*consecutive_newlines)++;
      if (*consecutive_newlines == 1) {
        if (*option_n && !*option_b) {
          n_option(start_of_line, line_number);
          *start_of_line = 1;
        }
        if (*option_e) {
          e_option(charic);
        }
        if (*option_E && !*option_e) {
          E_option(charic, printed, last_was_cr);
        }
        putchar('\n');
      } else {
        continue;
      }
    } else {
      ungetc(charic, fp);
      break;
    }
  }
  *consecutive_newlines = 0;
}
