cmake_minimum_required(VERSION 3.11)

project(rectangle-tireworld)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR})

add_executable(generate-RTW)
target_sources(generate-RTW PRIVATE generate-RTW.cc random.cc getopt.cc)