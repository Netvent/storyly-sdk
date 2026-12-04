// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "storyly_placement_flutter",
    platforms: [
        .iOS("13.0")
    ],
    products: [
        .library(name: "storyly-placement-flutter", targets: ["storyly_placement_flutter"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/Netvent/storyly-placement-ios.git", exact: "1.19.2")
    ],
    targets: [
        .target(
            name: "storyly_placement_flutter",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "StorylyPlacement", package: "storyly-placement-ios"),
                .product(name: "StorylyStoryBar", package: "storyly-placement-ios"),
                .product(name: "StorylyBanner", package: "storyly-placement-ios"),
                .product(name: "StorylyVideoFeed", package: "storyly-placement-ios"),
                .product(name: "StorylySwipeCard", package: "storyly-placement-ios"),
                .product(name: "StorylyCanvas", package: "storyly-placement-ios")
            ]
        )
    ]
)
