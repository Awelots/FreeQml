cmake_minimum_required(VERSION 3.16)
project(FreeQml LANGUAGES CXX)

set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

find_package(Qt6 6.2 REQUIRED COMPONENTS Quick QuickWidgets QuickControls2)

add_executable(FreeQml
    src/main.cpp
)

target_link_libraries(FreeQml PRIVATE 
    Qt6::Quick
    Qt6::QuickWidgets
    Qt6::QuickControls2
)

# 让可执行文件运行时能找到 qml/ 目录
# 将 qml 目录复制到构建目录
add_custom_command(TARGET FreeQml POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E copy_directory
        ${CMAKE_SOURCE_DIR}/qml $<TARGET_FILE_DIR:FreeQml>/qml
)
