
cmake_minimum_required(VERSION 3.10..4.10)

include(FetchContent)
function(import_local_toolkit fetch_declare_name source_dir )
    FetchContent_Declare(
        ${fetch_declare_name}
        SOURCE_DIR ${source_dir}
        DOWNLOAD_COMMAND ""
        ${ARGN}
    )
    FetchContent_MakeAvailable(${fetch_declare_name})
endfunction()

function(import_remote_toolkit fetch_declare_name git_tag )
    FetchContent_Declare(
        ${fetch_declare_name}
        GIT_REPOSITORY https://github.com/SLabuz95/Toolkit.git
        GIT_TAG        ${git_tag}
        ${ARGN}
    )
    FetchContent_MakeAvailable(${fetch_declare_name})
endfunction()

function(import_remote_toolkit_main_branch fetch_declare_name )
    FetchContent_Declare(
        ${fetch_declare_name}
        GIT_REPOSITORY https://github.com/SLabuz95/Toolkit.git
        GIT_TAG        main
        ${ARGN}
    )
    FetchContent_MakeAvailable(${fetch_declare_name})
endfunction()