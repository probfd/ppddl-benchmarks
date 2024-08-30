cmake_minimum_required(VERSION 3.11)

project(solver)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR})

add_executable(solver)
target_sources(solver PRIVATE solver.cc search_space.cc globals.cc state.cc successor_generator.cc random.cc)