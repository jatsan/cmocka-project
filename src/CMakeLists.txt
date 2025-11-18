# Create library for copy 
add_library(copy STATIC copy.c)

# Make header file available to copy
target_include_directories(copy PUBLIC ${PROJECT_SOURCE_DIR}/include)
