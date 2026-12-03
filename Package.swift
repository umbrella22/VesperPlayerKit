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
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.13.0/VesperPlayerKit.xcframework.zip",
            checksum: "fa3d62b7c4ede4c87104d81d6f63890976cdba7e4dd89ea030bd4b1f4ba8f6a9"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVCodec",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.13.0/VesperFFmpegAVCodec.xcframework.zip",
            checksum: "228d57ecfab84e3111b47ae146d6e4d41006cc98fa2f0739793a30ba326e0cdf"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVFormat",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.13.0/VesperFFmpegAVFormat.xcframework.zip",
            checksum: "f1c67629fbe93d496f1a3dbd9d2cd99d8f962e4903d5125653aaeaeb897a0928"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVUtil",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.13.0/VesperFFmpegAVUtil.xcframework.zip",
            checksum: "6203030c4c7703da60704902bb511d2d74e811c567a0387256b28d0b5d07e188"
        ),
        .binaryTarget(
            name: "VesperPlayerRemuxFfmpegPlugin",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.13.0/VesperPlayerRemuxFfmpegPlugin.xcframework.zip",
            checksum: "f14652f67526fad8dde8e4cdd78ba6baf471a53197ab192219344bf4a2e05a0b"
        ),
        .binaryTarget(
            name: "VesperPlayerSourceNormalizerFfmpegPlugin",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.13.0/VesperPlayerSourceNormalizerFfmpegPlugin.xcframework.zip",
            checksum: "ba7bf34bb97c2ef09b33e027012c0853ada051e2da302f9a443a749885a1eb7d"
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
