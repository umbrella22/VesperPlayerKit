// swift-tools-version: 5.10
import PackageDescription

let package = Package(
    name: "VesperPlayerKit",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v17),
    ],
    products: [
        .library(name: "VesperPlayerKit", targets: ["VesperPlayerKit"]),
        .library(name: "VesperPlayerKitUI", targets: ["VesperPlayerKitUI"]),
        .library(
            name: "VesperPlayerSourceNormalizerFfmpeg",
            targets: [
                "VesperPlayerSourceNormalizerFfmpegPlugin",
                "VesperFFmpegAVCodec",
                "VesperFFmpegAVFormat",
                "VesperFFmpegAVUtil",
            ]
        ),
        .library(
            name: "VesperPlayerRemuxFfmpeg",
            targets: [
                "VesperPlayerRemuxFfmpegPlugin",
                "VesperFFmpegAVCodec",
                "VesperFFmpegAVFormat",
                "VesperFFmpegAVUtil",
            ]
        ),
    ],
    targets: [
        .binaryTarget(
            name: "VesperPlayerKit",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.14.0/VesperPlayerKit.xcframework.zip",
            checksum: "4ffb41a70073fe0f7a8f0e129d02dfadaeb36271f85e387b31535ab7d97f0388"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVCodec",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.14.0/VesperFFmpegAVCodec.xcframework.zip",
            checksum: "df43c483fa88371f9d8831e221c37420199d275ace383e88af2ffec0da1c12f5"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVFormat",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.14.0/VesperFFmpegAVFormat.xcframework.zip",
            checksum: "67aefc6f4427ccc42291605296815703f6f6a40bea49996258bc987984a3e741"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVUtil",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.14.0/VesperFFmpegAVUtil.xcframework.zip",
            checksum: "7eff3838073b659bc53bfb740d093c680020737d7285bf5a55b52c760ef3f285"
        ),
        .binaryTarget(
            name: "VesperPlayerRemuxFfmpegPlugin",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.14.0/VesperPlayerRemuxFfmpegPlugin.xcframework.zip",
            checksum: "86c37689218968748fc261392355c74f918b379bec2c4bbaf880e73331d04263"
        ),
        .binaryTarget(
            name: "VesperPlayerSourceNormalizerFfmpegPlugin",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.14.0/VesperPlayerSourceNormalizerFfmpegPlugin.xcframework.zip",
            checksum: "9e55c700629c75b29a65d5dfaf4841a74816ed3482d1817f20ad5058542d4b12"
        ),
        .target(
            name: "VesperPlayerKitUI",
            dependencies: ["VesperPlayerKit"],
            path: "Sources/VesperPlayerKitUI",
            resources: [
                .process("Resources"),
            ]
        ),
    ]
)
