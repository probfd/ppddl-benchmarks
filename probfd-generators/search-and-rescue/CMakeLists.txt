cmake_minimum_required(VERSION 3.11)

project(search-and-rescue)

set(CMAKE_CXX_STANDARD 11)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR})

add_executable(generate-SnR)
target_sources(generate-SnR PRIVATE generate-SnR.cc getopt.cc)