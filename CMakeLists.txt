cmake_minimum_required(VERSION 3.16)
project(mocka_proj
  DESCRIPTION "C project integrating cmocka & ninja using submodules"
  LANGUAGES C)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

# Update the submodules
include(cmake/UpdateSubmodules.cmake)

set(CMOCKA_SOURCE_DIR ${CMAKE_SOURCE_DIR}/external/cmocka)
list(APPEND CMAKE_MODULE_PATH ${CMOCKA_SOURCE_DIR}/cmake/Modules)

# Enable testing for this project
option(BUILD_TESTS "Build the tests" ON)
if(BUILD_TESTS)
  # Add subdirectory for external library cmocka
  add_subdirectory(external/cmocka)
  include(AddCMockaTest)
  add_subdirectory(test)
endif()

# Add subdirectories with code
add_subdirectory(src)
