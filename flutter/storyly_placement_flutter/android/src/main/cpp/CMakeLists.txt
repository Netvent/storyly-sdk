cmake_minimum_required(VERSION 3.10)
project(storyly_placement_flutter_ffi LANGUAGES C)

add_library(storyly_placement_flutter_ffi SHARED sp_price_formatter.c)
target_link_options(storyly_placement_flutter_ffi PRIVATE "-Wl,-z,max-page-size=16384")
