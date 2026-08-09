// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "transcribe-cpp-swift",
    platforms: [
        .macOS(.v13),
    ],
    products: [
        .library(name: "TranscribeCpp", targets: ["TranscribeCpp"]),
    ],
    targets: [
        .binaryTarget(
            name: "CTranscribe",
            url: "https://github.com/Beingpax/Transcribe-cpp-swift/releases/download/0.2.0-dev.856d7c1/TranscribeCpp.xcframework.zip",
            checksum: "0852780af34c0d36aebc5379360ba323935c0ad1fa90bebaa1cca44f9c61e615"
        ),
        .target(
            name: "TranscribeCpp",
            dependencies: ["CTranscribe"],
            linkerSettings: [
                .linkedLibrary("c++"),
                .linkedLibrary("z"),
                .linkedFramework("Accelerate"),
                .linkedFramework("Foundation"),
                .linkedFramework("Metal"),
                .linkedFramework("MetalKit"),
            ]
        ),
        .testTarget(
            name: "TranscribeCppTests",
            dependencies: ["TranscribeCpp"]
        ),
    ]
)
