#ifndef S21_GREP_H
#define S21_GREP_H

#include <ctype.h>
#include <getopt.h>
#include <regex.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

// #include "s21_grep.c"

typedef struct {
  int e_opt;
  int i_opt;
  int v_opt;
  int n_opt;
  int c_opt;
  int l_opt;
  char* patterns;
  int count_pattern;
} grep_options;

#endif
