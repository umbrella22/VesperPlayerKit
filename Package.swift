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
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.12.0/VesperPlayerKit.xcframework.zip",
            checksum: "71bae2a0364d8f663a4b32adad7472c6dbc3a7b14be829f6fdf1e1c48d99315e"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVCodec",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.12.0/VesperFFmpegAVCodec.xcframework.zip",
            checksum: "45ca226838f6164d668716f828b9c6f3a3f5a71fe44834e4c1b70ed7a7251652"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVFormat",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.12.0/VesperFFmpegAVFormat.xcframework.zip",
            checksum: "53f7330c6c9367e9131a0ed06a6eea76e95c63e0eaf528deea049e083ff40989"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVUtil",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.12.0/VesperFFmpegAVUtil.xcframework.zip",
            checksum: "4744ca005008847b1946de7235a9fa8a4453afa680d618f1c92eb14d918ab05a"
        ),
        .binaryTarget(
            name: "VesperPlayerRemuxFfmpegPlugin",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.12.0/VesperPlayerRemuxFfmpegPlugin.xcframework.zip",
            checksum: "492a24e4b039a21230b62f75ffe803ec95ffa203ed20edc536f369cd7f93a63d"
        ),
        .binaryTarget(
            name: "VesperPlayerSourceNormalizerFfmpegPlugin",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.12.0/VesperPlayerSourceNormalizerFfmpegPlugin.xcframework.zip",
            checksum: "4201a5a2b5cfae1ed9787cb56d83edf998ba2eaa3482d699f092bd179c1b4956"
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
