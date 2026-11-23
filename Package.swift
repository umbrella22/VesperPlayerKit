// swift-tools-version: 5.10
import PackageDescription

let package = Package(
    name: "VesperPlayerKit",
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
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.11.0/VesperPlayerKit.xcframework.zip",
            checksum: "542d67937c801515c8e148022a7bb9a09c53bfc21ec664fe106ad634e6e876ef"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVCodec",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.11.0/VesperFFmpegAVCodec.xcframework.zip",
            checksum: "44c148cc64f15d701d94e1d83ef954c6ca54037a534cad0dbd1070c968b208e0"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVFormat",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.11.0/VesperFFmpegAVFormat.xcframework.zip",
            checksum: "7bf462c3197719ec8071dd903743d53bdf40df967c474935deb7ccfc4406c64b"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVUtil",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.11.0/VesperFFmpegAVUtil.xcframework.zip",
            checksum: "1bd3ae0da5d41c3a93de97820984575740bb8738dcefd8792a2a4c05c0f2c13c"
        ),
        .binaryTarget(
            name: "VesperPlayerRemuxFfmpegPlugin",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.11.0/VesperPlayerRemuxFfmpegPlugin.xcframework.zip",
            checksum: "8efc02b548b488dd2d8e954ab48d10780e52e370a47c11d64082eacd5f43065d"
        ),
        .binaryTarget(
            name: "VesperPlayerSourceNormalizerFfmpegPlugin",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.11.0/VesperPlayerSourceNormalizerFfmpegPlugin.xcframework.zip",
            checksum: "a217fa63a215453b4a486d22ce6f269ecb81f68f5def789a5f08e47848ec8395"
        ),
        .target(
            name: "VesperPlayerKitUI",
            dependencies: ["VesperPlayerKit"],
            path: "Sources/VesperPlayerKitUI"
        ),
    ]
)
