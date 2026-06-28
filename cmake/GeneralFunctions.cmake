

function(declare_git_local_project fetch_declare_name source_dir )
    FetchContent_Declare(
        ${fetch_declare_name}
        SOURCE_DIR ${source_dir}
        DOWNLOAD_COMMAND ""
        ${ARGN}
    )    
endfunction()

function(declare_git_remote_project fetch_declare_name git_repo git_tag )
    FetchContent_Declare(
        ${fetch_declare_name}
        GIT_REPOSITORY ${git_repo}
        GIT_TAG        ${git_tag}
        ${ARGN}
    )
endfunction()

function(get_recursive_files output_var_name dir file_pattern)
    if(dir STREQUAL "")
        file(GLOB_RECURSE files ${file_pattern})
    else()
        file(GLOB_RECURSE files ${dir}/${file_pattern})
    endif()
    set(${output_var_name} ${files} PARENT_SCOPE)
endfunction()


function(get_directories_paths output_var_name dir_path)
    file(GLOB filesList LIST_DIRECTORIES true ${dir_path}/*)
    set(dirList "")
    foreach(dir ${filesList})
        IF(IS_DIRECTORY ${dir})
            LIST(APPEND dirList ${dir})
        ENDIF()
    endforeach()
    set(${output_var_name} ${dirList} PARENT_SCOPE)
endfunction()

function(get_all_targets var dir_path)
    set(targets)
    get_all_targets_recursive(targets ${dir_path})
    set(${var} ${targets} PARENT_SCOPE)
endfunction()

macro(get_all_targets_recursive targets dir)
    get_directories_paths(subdirectories ${dir})
    foreach(subdir ${subdirectories})
        get_all_targets_recursive(${targets} ${subdir})
    endforeach()
    get_property(current_targets DIRECTORY ${dir} PROPERTY BUILDSYSTEM_TARGETS)
    list(APPEND ${targets} ${current_targets})
endmacro()

function(add_app target_name sources headers )
   add_executable(${target_name}
    ${sources}
    ${headers}
    ${ARGN})
endfunction()

function(add_headers_only_library target_name )
   add_library(${target_name} INTERFACE)
endfunction()

function(add_interface_library target_name  )
   add_headers_only_library(${target_name})
endfunction()

function(add_google_tests target_name 
tests
)
    if(BUILD_${target_name} )
        add_executable(${target_name}
        ${tests}
        )
        include(GoogleTest)
        gtest_discover_tests(${target_name})
    endif()
endfunction()

function(add_libraries_to_google_tests target_name)
    if(BUILD_${target_name} )        
        target_link_libraries(
            ${target_name}
            ${ARGN}
            )
    endif()
endfunction()

function(add_include_directories_to_google_tests target_name)
    if(BUILD_${target_name} )   
        target_include_directories(
        ${tests_target_name} 
        PUBLIC
            ${ARGN}
        )
    endif()
endfunction()

function(print_all_variables )
   get_cmake_property(_variableNames VARIABLES)
    list (SORT _variableNames)
    foreach (_variableName ${_variableNames})
        message(STATUS "${_variableName}=${${_variableName}}")
    endforeach()
endfunction()


function(get_dir_name output_var_name dir_var)
    set(dirName "")
    cmake_path(GET ${dir_var} FILENAME dirName)  
    set(${output_var_name} ${dirName} PARENT_SCOPE) 
endfunction()