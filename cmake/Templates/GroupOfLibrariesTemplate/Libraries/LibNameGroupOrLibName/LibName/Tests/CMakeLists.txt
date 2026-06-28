
# Setup cmake
cmake_minimum_required(VERSION 3.10..4.10)

# Preverification
if(NOT DEFINED TOOLKIT_DEFINED)
    message(FATAL_ERROR "Toolkit Repository shall be imported to Toolkit target.")
endif()
if(NOT DEFINED project_name)
    message(FATAL_ERROR "project_name variable required.")
endif()

# Prepare variables
set(tests_target_name ${project_name}_Tests )
get_recursive_files(${project_name}_TestsFiles "" *.cc)
list(APPEND libraries GTest::gtest_main ${project_name})
list(APPEND includeDirectories ${CMAKE_CURRENT_LIST_DIR}/../)

# Prepare options
option(BUILD_${project_name}_Tests "Builds the ${project_name} tests" OFF)

# Override options
set (BUILD_GMOCK OFF CACHE INTERNAL "Builds the googlemock subproject")
set (INSTALL_GTEST OFF CACHE INTERNAL "Enable installation of googletest. (Projects embedding googletest may want to turn this OFF.)")

# Get remote version of googletest
declare_git_remote_project(
  # Fetch target name
  googletest 
  # Git Repo                    
  https://github.com/google/googletest.git
  # Git tag                  
  "v1.17.0"                      
  # Additional arguments                      
  FIND_PACKAGE_ARGS NAMES GTest)

FetchContent_MakeAvailable(googletest)
message(STATUS "googletest Fetch Complete")

# Add tests, libraries and includes
add_google_tests(
    # Tests Target name
    ${tests_target_name} 
    # Tests List
    ${${project_name}_TestsFiles}
    )

 add_libraries_to_google_tests(
    # Tests Target name
    ${tests_target_name} 
    # Tests Libraries
    ${libraries}
    )   
 add_include_directories_to_google_tests(
    # Tests Target name
    ${tests_target_name} 
    # Tests Include Directories
    ${includeDirectories}
    )   

message(STATUS "Tests Target ${tests_target_name} Complete")

