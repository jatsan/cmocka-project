#!/bin/bash

# NOTE: Script must been run from root directory

# Reset any existing coverage data
#lcov --zerocounters --directory build

# Generate code coverage info
ctest -T Coverage

# Capture coverage information
lcov --capture -d build --output-file coverage_raw.info --branch-coverage --ignore-errors mismatch,unsupported

# Remove system libraries and Googletest code from the coverage report
lcov --remove coverage_raw.info '/usr/*' '*/_deps/*' -o coverage.info --ignore-errors unused

# Generate HTML report
genhtml coverage.info --output-directory coverage_report

# Open and view the HTML report in your browser
#xdg-open coverage_report/index.html
