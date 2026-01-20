#include "options.h"

int i_option(const char* bufer, const char* pattern) {
  int output = 0;
  size_t len_buf = strlen(bufer) + 1;
  size_t len_pattern = strlen(pattern) + 1;
  char* buf_copy = calloc(len_buf, sizeof(char));
  if (buf_copy == NULL) return 0;
  char* patt_copy = calloc(len_pattern, sizeof(char));
  if (patt_copy == NULL) {
    free(buf_copy);
    return 0;
  }
  for (size_t i = 0; i < len_buf; i++) {
    buf_copy[i] = tolower((unsigned char)bufer[i]);
  }
  for (size_t i = 0; i < len_pattern; i++) {
    patt_copy[i] = tolower((unsigned char)pattern[i]);
  }
  const char* cp = strstr(buf_copy, patt_copy);
  if (cp != NULL) {
    output = 1;
  }
  free(buf_copy);
  free(patt_copy);
  return output;
}

int e_option(const char* bufer, const char* pattern) {
  return (strstr(bufer, pattern) != NULL);
}

int regex_option(char* bufer, char* pattern, int ignore_case) {
  regex_t regex;
  int flags = REG_EXTENDED | REG_NOSUB;
  if (ignore_case) flags |= REG_ICASE;

  if (regcomp(&regex, pattern, flags) != 0) return 0;
  int result = (regexec(&regex, bufer, 0, NULL, 0) == 0);
  regfree(&regex);
  return result;
}

void Put_patterns(char** patterns, const char* optarg) {
  if (*patterns != NULL) {
    size_t old_len = strlen(*patterns);
    size_t new_len = strlen(optarg);
    size_t total_len = old_len + new_len + 2;  // +2 для "|" и "\0"

    char* new_patterns = realloc(*patterns, total_len);
    if (!new_patterns) {
      perror("Memory allocation failed");
    } else {
      strcat(new_patterns, "|");
      strcat(new_patterns, optarg);
      *patterns = new_patterns;
    }
  } else {
    *patterns = malloc(strlen(optarg) + 1);
    if (!*patterns) {
      perror("Memory allocation failed");
    } else
      strcpy(*patterns, optarg);
  }
}
