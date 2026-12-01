// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "cardinal",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Cardinal", targets: ["Cardinal"]),

        .library(
            name: "Cardinal Foundation Integration",
            targets: ["Cardinal Foundation Integration"]
        ),
        .library(name: "Cardinal Test Support", targets: ["Cardinal Test Support"]),
    ],
    traits: [
        .trait(name: "Algebra", description: "Algebra integration")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/algebra", branch: "main"),

        .package(url: "https://github.com/rule-codes/magnitude", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/addition",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/subtraction",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/tagged",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/carrier",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/property",
            branch: "main"
        ),
    ],
    targets: [
        .testTarget(name: "Cardinal Range Tests", dependencies: [.target(name: "Cardinal")]),
        .target(
            name: "Cardinal",
            dependencies: [
                .product(name: "Algebra", package: "algebra"),
                .product(name: "Magnitude", package: "magnitude"),
                .product(name: "Addition", package: "addition"),
                .product(name: "Subtraction", package: "subtraction"),
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Carrier", package: "carrier"),
                .product(name: "Property", package: "property"),
            ],
            path: "Sources/Cardinal",
            swiftSettings: [
                .define(
                    "SYNCHRONIZATION_AVAILABLE",
                    .when(platforms: [.macOS, .iOS, .tvOS, .watchOS, .visionOS, .linux, .windows])
                )
            ]
        ),

        .target(
            name: "Cardinal Foundation Integration",
            dependencies: [
                .target(name: "Cardinal")
            ],
            path: "Sources/Cardinal Foundation Integration"
        ),
        .target(
            name: "Cardinal Test Support",
            dependencies: [
                .target(name: "Cardinal")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Cardinal Tests",
            dependencies: [
                .product(name: "Algebra", package: "algebra"),
                .product(name: "Magnitude", package: "magnitude"),
                .target(name: "Cardinal"),
                .product(name: "Addition", package: "addition"),
                .product(name: "Subtraction", package: "subtraction"),
                .product(name: "Property", package: "property"),
                .product(name: "Tagged", package: "tagged"),
                .product(name: "Carrier", package: "carrier"),
                .target(name: "Cardinal Test Support"),
            ],
            path: "Tests/Cardinal Tests"
        ),
        .testTarget(
            name: "Consolidated Cardinal Property Tests",
            dependencies: [

                .target(name: "Cardinal"),
                .product(name: "Addition", package: "addition"),
                .product(name: "Subtraction", package: "subtraction"),
                .product(name: "Property", package: "property"),
            ],
            path: "Tests/Consolidated swift-cardinal-property"
        ),
        .testTarget(
            name: "Consolidated Cardinal Carrier Tests",
            dependencies: [
                .target(name: "Cardinal"), .product(name: "Carrier", package: "carrier"),
            ],
            path: "Tests/Consolidated swift-cardinal-carrier"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
