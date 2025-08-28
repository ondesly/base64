cmake_minimum_required(VERSION 3.14)

add_library(base64 STATIC
        base64.cpp
        base64/lib/codec_choose.c
        base64/lib/lib.c
        base64/lib/arch/avx/codec.c
        base64/lib/arch/avx2/codec.c
        base64/lib/arch/generic/codec.c
        base64/lib/arch/neon32/codec.c
        base64/lib/arch/neon64/codec.c
        base64/lib/arch/sse41/codec.c
        base64/lib/arch/sse42/codec.c
        base64/lib/arch/ssse3/codec.c)
add_library(dtor::base64 ALIAS base64)

target_include_directories(base64 PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>)

set_target_properties(base64 PROPERTIES C_STANDARD 11 C_STANDARD_REQUIRED YES)
set_target_properties(base64 PROPERTIES CXX_STANDARD 17 CXX_STANDARD_REQUIRED YES CXX_EXTENSIONS NO)