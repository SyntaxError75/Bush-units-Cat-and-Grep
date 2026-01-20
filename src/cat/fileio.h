#ifndef FILEIO_H
#define FILEIO_H

#include "s21_cat.h"

void File_io(int i, char** argv, const int* option_b, const int* option_e,
             const int* option_n, const int* option_s, const int* option_t,
             const int* option_v, const int* option_E, int* start_of_line,
             int* last_was_cr, int* current_line_empty, int* counter,
             int* line_number);

void first_skips(FILE* fp, int* charic_pf, int* consecutive_newlines,
                 const int* option_n, const int* option_b, int* start_of_line,
                 int* line_number, const int* option_e, const int* option_E,
                 int* printed, int* last_was_cr);

#endif
