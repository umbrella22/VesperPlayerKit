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
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.15.0/VesperPlayerKit.xcframework.zip",
            checksum: "820e99cf153a284f13e5cc2e3776878f7891bae7f19b04009ce4ca973cbfdf15"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVCodec",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.15.0/VesperFFmpegAVCodec.xcframework.zip",
            checksum: "dfa5e4820a28dcf075aa497447fa8d27e8ce8b2f32cebbc9634b974243e8bce3"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVFormat",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.15.0/VesperFFmpegAVFormat.xcframework.zip",
            checksum: "3a3a5b619f5049f8287336eb8d2d3bcd32ebd4e82642066bb7f49e7582b8a0f0"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVUtil",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.15.0/VesperFFmpegAVUtil.xcframework.zip",
            checksum: "99328149ad91283b8b1847a72243b2e1d96ed4d7f3f4d736c1909dbc4ac59412"
        ),
        .binaryTarget(
            name: "VesperPlayerRemuxFfmpegPlugin",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.15.0/VesperPlayerRemuxFfmpegPlugin.xcframework.zip",
            checksum: "c38b271917e6e814ab95f9e01c9352efec22a3f5d607c41f40199fdfe6179553"
        ),
        .binaryTarget(
            name: "VesperPlayerSourceNormalizerFfmpegPlugin",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.15.0/VesperPlayerSourceNormalizerFfmpegPlugin.xcframework.zip",
            checksum: "810f3b4d43ff0db730693f17ba21b30ebc1e97cf6fe4d189b4f5ef4cfca39bc1"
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
