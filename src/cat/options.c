#include "options.h"

#include <getopt.h>
#include <stdio.h>

static struct option long_options[] = {{"number-nonblank", no_argument, 0, 'b'},
                                       {"number", no_argument, 0, 'n'},
                                       {"squeeze-blank", no_argument, 0, 's'},
                                       {0, 0, 0, 0}};

void b_option(int* current_line_empty, int charic, int* counter) {
  if (*current_line_empty && charic != '\n') {
    (*counter)++;
    printf("%6d\t", *counter);
    *current_line_empty = 0;
  }
}

void v_option(int* charic, int* printed) {
  unsigned char c = (unsigned char)*charic;

  if (c == 127) {
    printf("^?");
    *printed = 1;
  } else if (c < 32 && c != 9 && c != 10) {
    printf("^%c", c + 64);
    *printed = 1;
  } else if (c >= 128 && c < 128 + 32) {
    printf("M-^%c", c - 128 + 64);
    *printed = 1;
  }
}

void e_option(int charic) {
  if (charic == '\n') {
    printf("$");
  }
}

void E_option(int charic, int* printed, int* last_was_cr) {
  if (charic == '\r') {
    *last_was_cr = 1;
    *printed = 1;
  } else if (charic == '\n') {
    if (*last_was_cr) {
      printf("^M$");
      *last_was_cr = 0;
    } else {
      printf("$");
    }
  } else {
    if (*last_was_cr) {
      *last_was_cr = 0;
    }
  }
}

void t_option(int* charic) {
  *charic = 73;
  printf("^");
}

void n_option(int* start_of_line, int* line_number) {
  if (*start_of_line) {
    printf("%6d\t", (*line_number)++);
    *start_of_line = 0;
  }
}

void s_option(int charic, int* consecutive_newlines, int* need_output) {
  if (charic == '\n') {
    (*consecutive_newlines)++;
    if (*consecutive_newlines > 2) {
      *need_output = 0;
    }
  } else {
    *consecutive_newlines = 0;
  }
}

void choice_option(int* c, int argc, char** argv, int* option_b, int* option_e,
                   int* option_n, int* option_s, int* option_t, int* option_v,
                   int* option_E, int* option_index, int* optind_from_fun) {
  while ((*c = getopt_long(argc, argv, "benstvET", long_options,
                           option_index)) != -1) {
    switch (*c) {
      case 'b':
        *option_b = 1;
        break;
      case 'e':
        *option_e = 1;
        *option_v = 1;
        break;
      case 'n':
        *option_n = 1;
        break;
      case 's':
        *option_s = 1;
        break;
      case 't':
        *option_t = 1;
        *option_v = 1;
        break;
      case 'v':
        *option_v = 1;
        break;
      case 'E':
        *option_E = 1;
        break;
      case 'T':
        *option_t = 1;
        break;
      default:
        printf("Неизвестная опция: -%c\n", *c);
        break;
    }
  }
  *optind_from_fun = optind;
}
