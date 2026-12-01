// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "AppHarbrSDKUnityPlugin",
    platforms: [
        .iOS(.v12),
    ],
    products: [
        .library(
            name: "AppHarbrSDKUnityPlugin",
            targets: ["AppHarbrSDKUnityPluginKit"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/GeoEdgeSDK/AppHarbrSDK.git", "1.38.0"..<"2.0.0"),
    ],
    targets: [
        .binaryTarget(
            name: "AppHarbrSDKUnityPlugin",
            url: "https://geoedge-rum.s3.us-east-1.amazonaws.com/sdk/released_versions/ios-deployment/AppHarbrSDKUnityPlugin-iOS-1.19.0.0.zip",
            checksum: "447ef1ccb7a9641b971e38d78da98aafb2ce3a84ae36b1a4e51a15940ee63e7b"
        ),
        .target(
            name: "AppHarbrSDKUnityPluginKit",
            dependencies: [
                "AppHarbrSDKUnityPlugin",
                .product(name: "AppHarbrSDK", package: "AppHarbrSDK"),
            ],
            path: "AppHarbrSDKUnityPlugin",
            sources: ["Sources"]
        ),
    ]
)
