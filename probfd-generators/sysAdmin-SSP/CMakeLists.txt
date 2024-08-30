cmake_minimum_required(VERSION 3.11)

project(sysadmin-ssp)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR})

add_executable(generate-SA)
target_sources(generate-SA PRIVATE generate-SA.cc random.cc getopt.cc)