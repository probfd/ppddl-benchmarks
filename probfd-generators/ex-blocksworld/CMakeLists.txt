cmake_minimum_required(VERSION 3.11)

project(blocksworld)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR})

add_executable(bwstates)
target_sources(bwstates PRIVATE bwstates.cc getopt.cc random.cc)

add_executable(ex-blocksworld)
target_sources(ex-blocksworld PRIVATE ex-blocksworld.cc getopt.cc)