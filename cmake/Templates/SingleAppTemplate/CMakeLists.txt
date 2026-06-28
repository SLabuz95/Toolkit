# Setup cmake
cmake_minimum_required(VERSION 3.10..4.10)
# Uncomment if you want to test anything
#enable_testing()

# Prepare variable 
set(project_name <enter_project_name>)
set(project_version <enter_project_version>)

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

# Initialize the project
project(${project_name} LANGUAGES CXX VERSION ${project_version})

# Get dependencies
# For Example:
# Get remote version of CppGeneralLibraries
#declare_git_remote_project(
#    # Fetch Target Name
#    CppGeneralLibraries
#    # git_repo
#    https://github.com/SLabuz95/Cpp-General-Libraries.git
#    # git_branch
#    main
#    )
#FetchContent_MakeAvailable(CppGeneralLibraries)
#message(STATUS "CppGeneralLibraries Fetch Complete")

# Get all sources and headers for the project
get_recursive_files(sources src/ *.cpp)
get_recursive_files(headers src/ *.hpp)
message(STATUS "Sources and Headers List Complete")

# Define executable for the project
add_app(${project_name} ${sources} ${headers})

target_include_directories(${project_name}
    PUBLIC
        src
    )

# Link libraries
# For Example:
#target_link_libraries(${project_name}
#    PRIVATE
#    CppLibraries
#    )
 
# Set some target properties
# For Example
#set_target_properties(${project_name} PROPERTIES
#    WIN32_EXECUTABLE ON
#    MACOSX_BUNDLE ON
#)   
#message(STATUS "App Target Complete")

# If tests directory defined add tests
# For example
if(EXISTS ${CMAKE_CURRENT_LIST_DIR}/Tests/CMakeLists.txt)
    add_subdirectory(Tests)
endif()
