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
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.12.1/VesperPlayerKit.xcframework.zip",
            checksum: "b14acdb0c10261d865b3fc80e4c6e08a30f73c7dea1de0dafe503c815405ab82"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVCodec",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.12.1/VesperFFmpegAVCodec.xcframework.zip",
            checksum: "88cd3eb5d293d601696d05755b6ffc76cd6fcc47610cec82d882851964e55d76"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVFormat",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.12.1/VesperFFmpegAVFormat.xcframework.zip",
            checksum: "e3acd400077243607ec9fd64308e9e1d4896eb3954a10d8e92554efe964195fb"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVUtil",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.12.1/VesperFFmpegAVUtil.xcframework.zip",
            checksum: "19b6ae60d481ef1356fcd3fd5cd5ba544573b3006d393c904c231fefaa739f8e"
        ),
        .binaryTarget(
            name: "VesperPlayerRemuxFfmpegPlugin",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.12.1/VesperPlayerRemuxFfmpegPlugin.xcframework.zip",
            checksum: "c125b4275058d03152dacdbdd6db196f40254e21004bcc9672cbc376b5b381b0"
        ),
        .binaryTarget(
            name: "VesperPlayerSourceNormalizerFfmpegPlugin",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.12.1/VesperPlayerSourceNormalizerFfmpegPlugin.xcframework.zip",
            checksum: "fd0c53d8091716d68943a555ce3ffc10b9db6dcec6b4d4e4ef765f8d8d7a5710"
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
