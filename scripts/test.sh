#!/bin/bash

# NOTE: The following script must be executed from the root directory

# Run unit and intergration tests using ctest
# and create test coverage files
ctest --test-dir build --output-on-failure -T Test -T Coverage

# Run code coverage script
#./scripts/create_code_coverage_report.sh
