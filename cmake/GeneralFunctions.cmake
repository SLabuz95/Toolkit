function(add_git_local_project fetch_declare_name source_dir )
    FetchContent_Declare(
        ${fetch_declare_name}
        SOURCE_DIR ${source_dir}
        DOWNLOAD_COMMAND ""
        ${ARGN}
    )
endfunction()

function(add_git_remote_project fetch_declare_name git_repo git_tag )
    FetchContent_Declare(
        ${fetch_declare_name}
        GIT_REPOSITORY ${git_repo}
        GIT_TAG        ${git_tag}
        ${ARGN}
    )
endfunction()

function(get_recursive_files output_var_name dir file_pattern)
    file(GLOB_RECURSE files ${dir}/${file_pattern})
    set(${output_var_name} ${files} PARENT_SCOPE)
endfunction()


function(add_app target_name sources headers )
   add_executable(${target_name}
    ${sources}
    ${headers}
    ${ARGN})
endfunction()


function(print_all_variables )
   get_cmake_property(_variableNames VARIABLES)
    list (SORT _variableNames)
    foreach (_variableName ${_variableNames})
        message(STATUS "${_variableName}=${${_variableName}}")
    endforeach()
endfunction()