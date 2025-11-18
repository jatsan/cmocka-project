#!/bin/bash

# NOTE: The following script must be executed from the root directory

# Generate ninja build files for the project using cmake
# and then build the project using ninja
cmake -S . -B build -DCMAKE_BUILD_TYPE=Debug -DWITH_EXAMPLES=OFF -G Ninja && ninja -C build
