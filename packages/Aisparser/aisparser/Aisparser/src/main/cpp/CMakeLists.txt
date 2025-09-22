# CMakeLists.txt for ohos_aisparser Harmony Runtime
cmake_minimum_required(VERSION 3.5.0)
project(ohos_aisparser_harmony)

set(NATIVERENDER_ROOT_PATH ${CMAKE_CURRENT_SOURCE_DIR})

add_subdirectory(boundscheck)

if(DEFINED PACKAGE_FIND_FILE)
    include(${PACKAGE_FIND_FILE})
endif()

# 设置AKI根路径
set(AKI_ROOT_PATH ${CMAKE_CURRENT_SOURCE_DIR}/../../../oh_modules/@ohos/aki)
set(CMAKE_MODULE_PATH ${AKI_ROOT_PATH})
find_package(Aki REQUIRED)

# 头文件目录
include_directories(
    ${NATIVERENDER_ROOT_PATH}
    ${NATIVERENDER_ROOT_PATH}/include
    ${NATIVERENDER_ROOT_PATH}/boundscheck/third_party_bounds_checking_function/include
    ${NATIVERENDER_ROOT_PATH}/boundscheck/third_party_bounds_checking_function/src
)

add_subdirectory(thirdparty)
# 创建共享库
add_library(aisparser SHARED napi_init.cpp)

# 链接系统库
target_link_libraries(aisparser PUBLIC libace_napi.z.so thirdparty)
target_link_libraries(aisparser PUBLIC hilog_ndk.z.so)
target_link_libraries(aisparser PUBLIC boundscheck)

# 链接二进制依赖 & 头文件
target_link_libraries(aisparser PUBLIC Aki::libjsbind)
