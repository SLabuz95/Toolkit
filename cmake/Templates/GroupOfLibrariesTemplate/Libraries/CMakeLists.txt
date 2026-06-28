# Setup cmake
cmake_minimum_required(VERSION 3.10..4.10)
enable_testing()

# Preverification
if(NOT DEFINED TOOLKIT_DEFINED)
    message(FATAL_ERROR "Toolkit Repository shall be imported to Toolkit target.")
endif()
if(NOT DEFINED project_name)
    message(FATAL_ERROR "project_name variable required.")
endif()

get_directories_paths(dirList ${CMAKE_CURRENT_LIST_DIR})
foreach(dir ${dirList}) 
    add_subdirectory(${dir})    
endforeach()






