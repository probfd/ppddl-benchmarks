cmake_minimum_required(VERSION 3.11)

project(elevators)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR})

add_executable(elevators)
target_sources(elevators PRIVATE elevators.cc random.cc)