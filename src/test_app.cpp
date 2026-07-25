#include "test_app.h"

extern "C" {

FFI_PLUGIN_EXPORT int32_t calculate(int32_t a, int32_t b, const char* op) {
  if (strcmp(op, "add") == 0) return a + b;
  if (strcmp(op, "sub") == 0) return a - b;
  if (strcmp(op, "mul") == 0) return a * b;
  return 0;
}

FFI_PLUGIN_EXPORT char* get_formatted_result(int32_t a, int32_t b,
                                              const char* op, int32_t result) {
  const int kBufSize = 128;
  char* str = static_cast<char*>(malloc(kBufSize));
  if (!str) return nullptr;

  const char* symbol;
  if (strcmp(op, "add") == 0)      symbol = "+";
  else if (strcmp(op, "sub") == 0) symbol = "-";
  else if (strcmp(op, "mul") == 0) symbol = "*";
  else                              symbol = "?";

  snprintf(str, kBufSize, "%d %s %d = %d", a, symbol, b, result);
  return str;
}

FFI_PLUGIN_EXPORT void free_string(char* str) {
  free(str);
}

}
