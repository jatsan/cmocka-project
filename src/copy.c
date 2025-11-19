#include <stddef.h>

#include "copy.h"

void *copy(void *destination, const void *source, size_t num) {
  char *dst = destination;
  const char *src = source;
  // set the content of the first block on memory for each pointers
  // address equal
  *dst = *src;

  // now increment each ptr position by 1 byte while setting content of
  // each location equal until num bytes reached
  for (size_t i = 1; i <= num; i++)
    *(dst++) = *(src++);

  return destination;
}
