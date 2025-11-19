# Unit tests for copy function
add_cmocka_test(unit_tests
  SOURCES copy_test.c
  COMPILE_OPTIONS ${DEFAULT_C_COMPILE_FLAGS} --coverage
  LINK_LIBRARIES copy cmocka::cmocka
  LINK_OPTIONS --coverage)
add_cmocka_test_environment(unit_tests)
