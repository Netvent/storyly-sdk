// swift-tools-version: 6.0
import PackageDescription

let reactNativeHeaders: [Target.Dependency] = [
    .product(name: "ReactHeaders", package: "ReactNative"),
    .product(name: "ReactNativeHeaders", package: "ReactNative"),
    .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
    .product(name: "ReactAppHeaders", package: "React-GeneratedCode"),
]

let storylyProducts: [Target.Dependency] = [
    .product(name: "StorylyPlacement", package: "storyly-placement-ios"),
    .product(name: "StorylyStoryBar", package: "storyly-placement-ios"),
    .product(name: "StorylyBanner", package: "storyly-placement-ios"),
    .product(name: "StorylyVideoFeed", package: "storyly-placement-ios"),
    .product(name: "StorylySwipeCard", package: "storyly-placement-ios"),
    .product(name: "StorylyCanvas", package: "storyly-placement-ios"),
]

let package = Package(
    name: "StorylyPlacementReactNative",
    platforms: [.iOS("15.1")],
    products: [
        .library(name: "StorylyPlacementReactNative", targets: ["StorylyPlacementReactNative"]),
    ],
    dependencies: [
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
        .package(name: "React-GeneratedCode", path: "../../../ios"),
        .package(url: "https://github.com/Netvent/storyly-placement-ios.git", exact: "1.20.1"),
    ],
    targets: [
        .target(
            name: "StorylyPlacementReactNativeSwift",
            dependencies: storylyProducts,
            path: "ios/Common",
            swiftSettings: [.swiftLanguageMode(.v5)]
        ),
        .target(
            name: "StorylyPlacementReactNative",
            dependencies: ["StorylyPlacementReactNativeSwift"] + reactNativeHeaders,
            path: "ios/NewArch",
            publicHeadersPath: ".",
            cSettings: [
                .define("RCT_NEW_ARCH_ENABLED", to: "1"),
            ],
            cxxSettings: [
                .define("RCT_NEW_ARCH_ENABLED", to: "1"),
                .define("DEBUG", .when(configuration: .debug)),
                .define("NDEBUG", .when(configuration: .release)),
            ],
            linkerSettings: [
                .linkedFramework("UIKit"),
                .linkedFramework("Foundation"),
            ]
        ),
    ],
    cxxLanguageStandard: .cxx20
)
