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
        .library(
            name: "VesperPlayerPerformanceDiagnostics",
            targets: ["VesperPlayerPerformanceDiagnosticsPlugin"]
        ),
    ],
    targets: [
        .binaryTarget(
            name: "VesperPlayerKit",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.10.0/VesperPlayerKit.xcframework.zip",
            checksum: "bcdc22186cddd666df0bd3968239582d12672f124137b0ebcbd1783e8ce66d93"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVCodec",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.10.0/VesperFFmpegAVCodec.xcframework.zip",
            checksum: "5559a4a89613cccb7bac22576650a210fea50d68bf765ec777e2e6df38a32d96"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVFormat",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.10.0/VesperFFmpegAVFormat.xcframework.zip",
            checksum: "98ffe0f108223c6fa581c1fd98d45264ed64c9497b9825dafa62dfe1f9d73e8d"
        ),
        .binaryTarget(
            name: "VesperFFmpegAVUtil",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.10.0/VesperFFmpegAVUtil.xcframework.zip",
            checksum: "5ef151cf8dae6f2d7e6a9ae560895f1958ef1d9225c16038d82a6af895cc4f0c"
        ),
        .binaryTarget(
            name: "VesperPlayerRemuxFfmpegPlugin",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.10.0/VesperPlayerRemuxFfmpegPlugin.xcframework.zip",
            checksum: "7405a20b28573542c8593fef99b85a945ef336fa40ece5d4f5e46ee10a1e514b"
        ),
        .binaryTarget(
            name: "VesperPlayerSourceNormalizerFfmpegPlugin",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.10.0/VesperPlayerSourceNormalizerFfmpegPlugin.xcframework.zip",
            checksum: "0f867523939833356ee9056984da7bffc65b6a762fa7aeb9ec080f0bbc27ba64"
        ),
        .binaryTarget(
            name: "VesperPlayerPerformanceDiagnosticsPlugin",
            url: "https://github.com/umbrella22/Vesper/releases/download/v0.10.0/VesperPlayerPerformanceDiagnosticsPlugin.xcframework.zip",
            checksum: "f70568a59c2e89a3cda680a28c1f8ce64ddfb85acc92e6e059d03f225628fc65"
        ),
        .target(
            name: "VesperPlayerKitUI",
            dependencies: ["VesperPlayerKit"],
            path: "Sources/VesperPlayerKitUI"
        ),
    ]
)
