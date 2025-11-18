#!/bin/bash

# NOTE: The following script must be executed from the root directory

# Run unit and intergration tests using ctest 
# and set color flag for googletest output
ctest --test-dir build --output-on-failure -T Test 

# Run code coverage script
#./scripts/create_code_coverage_report.sh
