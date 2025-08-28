// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "base64",
    products: [
        .library(name: "base64", targets: ["c_base64"]),
    ],
    targets: [
        .target(
            name: "c_base64",
            path: "src",
            sources: [
                "base64.cpp",
                "base64/lib/codec_choose.c",
                "base64/lib/lib.c",
                "base64/lib/arch/avx/codec.c",
                "base64/lib/arch/avx2/codec.c",
                "base64/lib/arch/generic/codec.c",
                "base64/lib/arch/neon32/codec.c",
                "base64/lib/arch/neon64/codec.c",
                "base64/lib/arch/sse41/codec.c",
                "base64/lib/arch/sse42/codec.c",
                "base64/lib/arch/ssse3/codec.c"
            ]
        )
    ],
    cxxLanguageStandard: .cxx17
)
