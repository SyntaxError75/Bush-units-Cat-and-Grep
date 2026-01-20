#include "s21_grep.h"

int regex_option(char* bufer, char* pattern, int ignore_case);
int i_option(const char* bufer, const char* pattern);
int e_option(const char* bufer, const char* pattern);
void Put_patterns(char** patterns, const char* optarg);
