// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "VIDVOrchestrator",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "VIDVOrchestrator",
            targets: ["VIDVOrchestrator", "VIDVOrchestratorDependencies"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/Valify-Solutions/ios-VIDVBiometrics-SPM.git", .exact("1.2.0")),
        .package(url: "https://github.com/Valify-Solutions/VIDVDocKit-SPM.git", .exact("2.1.0")),
        .package(url: "https://github.com/Valify-Solutions/VIDVOtp-SPM.git", .exact("1.1.0")),
    ],
    targets: [
        .binaryTarget(
            name: "VIDVOrchestrator",
            url: "https://valify-public-sdks.s3.eu-central-1.amazonaws.com/VIDVOrchestrator/1.2.1/VIDVOrchestrator.zip",
            checksum: "acfa8656ca8ab0655c42e335b163be66b81a80b7196ab21ef12271c1970692b1"
        ),
        .target(
            name: "VIDVOrchestratorDependencies",
            dependencies: [
                .target(name: "VIDVOrchestrator"),
                .product(name: "VIDVBiometrics", package: "ios-VIDVBiometrics-SPM"),
                .product(name: "VIDVDocKit", package: "VIDVDocKit-SPM"),
                .product(name: "VIDVOTP", package: "VIDVOtp-SPM"),
            ]
        )
    ]
)
