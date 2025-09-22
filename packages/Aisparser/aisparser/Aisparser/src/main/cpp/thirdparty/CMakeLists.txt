# thirdparty/CMakeLists.txt
cmake_minimum_required(VERSION 3.5.0)

# aisparser-c 源文件
add_library(thirdparty STATIC
    access.c
    imo.c
    nmea.c
    seaway.c
    sixbit.c
    vdm_parse.c
)

target_include_directories(thirdparty PUBLIC ${CMAKE_CURRENT_SOURCE_DIR})

# C++ 编译选项
target_compile_options(thirdparty PRIVATE
    -Wall
    -Wextra
)
set_target_properties(thirdparty PROPERTIES
    C_STANDARD 99
    C_STANDARD_REQUIRED ON
)
