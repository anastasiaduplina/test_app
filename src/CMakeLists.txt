# The Flutter tooling requires that developers have CMake 3.10 or later
# installed. You should not increase this version, as doing so will cause
# the plugin to fail to compile for some customers of the plugin.
cmake_minimum_required(VERSION 3.10)

project(test_app_library VERSION 0.0.1 LANGUAGES CXX)

add_library(test_app SHARED
  "test_app.cpp"
)

set_target_properties(test_app PROPERTIES
  PUBLIC_HEADER test_app.h
  OUTPUT_NAME "test_app"
  CXX_STANDARD 17
  CXX_STANDARD_REQUIRED ON
)

target_compile_definitions(test_app PUBLIC DART_SHARED_LIB)

if (ANDROID)
  # Support Android 15 16k page size
  target_link_options(test_app PRIVATE "-Wl,-z,max-page-size=16384")
endif()
