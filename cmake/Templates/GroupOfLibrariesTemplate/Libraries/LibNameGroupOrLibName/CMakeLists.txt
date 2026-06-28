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
get_dir_name(project_name CMAKE_CURRENT_LIST_DIR) 
set(project_name ${prefix}_${project_name})

get_directories_paths(dirList ${CMAKE_CURRENT_LIST_DIR})
foreach(dir ${dirList})
    add_subdirectory(${dir})    
endforeach()





