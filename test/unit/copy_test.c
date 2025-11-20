// Must include the cmocka headers to use the testing library
#include <setjmp.h> // IWYU pragma: keep
#include <stdarg.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

#include <cmocka.h>

#include "copy.h"

/**
 * All tests must live within TEST* blocks
 * Inside of the TEST block is a standard C++ scope
 * param 1 defines topic of our test
 * param 2 represents the name of this particular test
 * It should be descriptive and readable to the user
 * TEST is a macro, i.e., preprocessor replaces it with some code
 */
static void test_return_dest_ptr_equal(void **state) {
  char src[] = "hello";
  char dst[sizeof(src)];
  void *rv = copy(dst, src, sizeof(src));
  assert_ptr_equal(rv, dst);
}

static void test_string_equal(void **state) {
  char src[] = "hello";
  char dst[sizeof(src)];
  copy(dst, src, sizeof(src));
  assert_string_equal(dst, src);
}

int main(void) {
  const struct CMUnitTest tests[] = {
      cmocka_unit_test(test_return_dest_ptr_equal),
      cmocka_unit_test(test_string_equal),
  };

  return cmocka_run_group_tests(tests, NULL, NULL);
}
