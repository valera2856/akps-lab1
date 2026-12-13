cmake_minimum_required(VERSION 3.16)
project(hello VERSION 1.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

add_library(hello_lib src/hello.cpp)
target_include_directories(hello_lib PUBLIC src)

add_executable(hello src/main.cpp)
target_link_libraries(hello PRIVATE hello_lib)

option(BUILD_TESTING "Build tests" ON)
if(BUILD_TESTING)
  include(FetchContent)
  FetchContent_Declare(
    googletest
    URL https://github.com/google/googletest/archive/refs/tags/v1.15.2.zip
    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
  )
  set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
  FetchContent_MakeAvailable(googletest)

  enable_testing()
  add_executable(hello_tests tests/test_hello.cpp)
  target_link_libraries(hello_tests PRIVATE hello_lib GTest::gtest_main)
  include(GoogleTest)
  gtest_discover_tests(hello_tests)
endif()
