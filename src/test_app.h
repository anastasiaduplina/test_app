#pragma once

#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#ifdef __cplusplus
extern "C" {
#endif

#if _WIN32
#define FFI_PLUGIN_EXPORT __declspec(dllexport)
#else
#define FFI_PLUGIN_EXPORT
#endif

// считает результат над двумя числами a и b.
// выполняет add/sub/mul и возвращает результат.
FFI_PLUGIN_EXPORT int32_t calculate(int32_t a, int32_t b, const char* op);

// возвращает форматированный результат вида "2 * 4 = 8".
FFI_PLUGIN_EXPORT char* get_formatted_result(int32_t a, int32_t b,
                                              const char* op, int32_t result);

// освобождает строку
FFI_PLUGIN_EXPORT void free_string(char* str);

#ifdef __cplusplus
}
#endif
