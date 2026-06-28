# Setup cmake
cmake_minimum_required(VERSION 3.10..4.10)
# Uncomment if you want to test anything
#enable_testing()

# Prepare variables
# Set project_name:
# Example:
set(project_name <enter_project_name>)
# OR 
# set project_name based on current directory name
# Example:
 get_dir_name(project_name CMAKE_CURRENT_LIST_DIR)
#----------
set(project_version <enter_project_version>)

# Prepare options

# Override options
set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Initialize the project
project(${project_name} LANGUAGES CXX VERSION ${project_version})

# Use remote version of toolkit 
include(cmake/ImportToolkit.cmake)
import_remote_toolkit_main_branch(
    Toolkit 
    ${CMAKE_CURRENT_LIST_DIR}/../Toolkit/
)
message(STATUS "Toolkit Fetch Complete")

# Define headers only library / interface for the project
add_headers_only_library(${project_name})

# Setup Interface Libraries
add_subdirectory(Libraries)

# Get all targets except test targets
get_all_targets(targets ${CMAKE_CURRENT_LIST_DIR}/Libraries)
list(FILTER targets EXCLUDE REGEX ".+_Tests$")

target_link_libraries(
  ${project_name}
INTERFACE
  ${targets}
)

target_include_directories(
  ${project_name}
  INTERFACE
  ${CMAKE_CURRENT_LIST_DIR}/Libraries/)
  
message(STATUS "Project Subdirectories Traverse Complete")
