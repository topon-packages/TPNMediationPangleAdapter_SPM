// swift-tools-version:5.6
import PackageDescription

let package = Package(
    name: "TPNMediationPangleAdapter",
    platforms: [.iOS(.v12)],
    products: [
        .library(
            name: "TPNMediationPangleAdapter",
            targets: ["TPNMediationPangleAdapterTarget"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/topon-packages/TPNiOS_SPM.git", from: "6.5.60"),
        .package(url: "https://github.com/bytedance/AdsGlobalPackage.git", exact: "8.5.0-release.6")
    ],
    targets: [
        .binaryTarget(
            name: "AnyThinkPangleAdapter",
            url: "https://topon-sdk-release.oss-accelerate.aliyuncs.com/TPN_Release/iosnetwork_2/AnyThinkPangleAdapter/8050006.2.0/AnyThinkPangleAdapter-8050006.2.0.zip",
            checksum: "3f77fbabec54dde242a8e6180893e926f07bf20e84be3ecca2c6d9c83154ce98"
        ),
        .target(
            name: "TPNMediationPangleAdapterTarget",
            dependencies: [
                "AnyThinkPangleAdapter",
                .product(name: "TPNiOS", package: "TPNiOS_SPM"),
                .product(name: "AdsGlobalPackage", package: "AdsGlobalPackage")
            ],
            path: "Sources/TPNMediationPangleAdapterTarget"
        )
    ]
)