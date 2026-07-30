cmake_minimum_required(VERSION 3.10)

project(robot_controller)

set(CMAKE_CXX_STANDARD 17)

add_library(
    robot
    SHARED
    src/robot_controller.cpp
)

target_include_directories(
    robot PUBLIC include
)
