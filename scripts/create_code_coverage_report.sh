#!/bin/bash

# NOTE: Script must been run from root directory

# Reset any existing coverage data
#lcov --zerocounters --directory build

# Generate code coverage info
# ctest -T Coverage

# Capture coverage information
lcov --directory build --capture --output-file coverage_raw.info --branch-coverage --ignore-errors mismatch,unsupported

# Generate coverage output-file
lcov --remove coverage_raw.info -o coverage.info --ignore-errors unused

# Generate HTML report
genhtml --output-directory coverage_report coverage.info

# Open and view the HTML report in your browser
#xdg-open coverage_report/index.html
