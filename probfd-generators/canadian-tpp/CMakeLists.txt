cmake_minimum_required(VERSION 3.11)

project(tpp)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR})

add_executable(tpp)
target_sources(tpp PRIVATE main.cc random.cc)