#ifndef OPTIONS_H
#define OPTIONS_H

#include <getopt.h>

void choice_option(int* c, int argc, char** argv, int* option_b, int* option_e,
                   int* option_n, int* option_s, int* option_t, int* option_v,
                   int* option_E, int* option_index, int* optind_from_fun);

void b_option(int* current_line_empty, int charic, int* counter);
void v_option(int* charic, int* printed);
void e_option(int charic);
void E_option(int charic, int* printed, int* last_was_cr);
void t_option(int* charic);
void n_option(int* start_of_line, int* line_number);
void s_option(int charic, int* consecutive_newlines, int* need_output);

#endif
