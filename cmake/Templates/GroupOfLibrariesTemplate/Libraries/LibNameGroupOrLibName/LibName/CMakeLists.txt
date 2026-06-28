# Setup cmake
cmake_minimum_required(VERSION 3.10..4.10)

# Preverification
if(NOT DEFINED TOOLKIT_DEFINED)
    message(FATAL_ERROR "Toolkit Repository shall be imported to Toolkit target.")
endif()
if(NOT DEFINED project_name)
    message(FATAL_ERROR "project_name variable required.")
endif()

# Update project_name
set(prefix ${project_name})
get_dir_name(project_name CMAKE_CURRENT_LIST_DIR )   

# Prepare variables
set(project_name ${prefix}_${project_name})   
set(project_version <enter_project_version>)
set(TargetName ${project_name})

# Prepare options

# Override options


# Initialize the project
project(${project_name} VERSION ${project_version})

# Get all header files
get_recursive_files(
    #Output name
    headers 
    #Dir
    ""
    # File Pattern
    *.hpp)

# Setup Interface Library
add_headers_only_library(${TargetName})

target_sources(${TargetName}
    PRIVATE
    ${headers}
)

#Add some dependencies
# For example
#target_link_libraries(${TargetName}
#    INTERFACE
#    Qt6::Widgets
#    Qt6::Core
#)


if(EXISTS ${CMAKE_CURRENT_LIST_DIR}/Tests/CMakeLists.txt)
    add_subdirectory(Tests)
endif()

