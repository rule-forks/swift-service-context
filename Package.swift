// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "apple-swift-service-context",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "ServiceContextModule", targets: ["ServiceContextModuleCompatibility"]),
        // The deprecated names from before `ServiceContext`.
        .library(name: "InstrumentationBaggage", targets: ["InstrumentationBaggage"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-forks/apple-swift-distributed-tracing", branch: "main")
    ],
    targets: [
        // The module `ServiceContextModule` is a target of apple-swift-distributed-tracing, in its product
        // `Instrumentation`. Target names are unique across the package graph, so this target has another name.
        .target(
            name: "ServiceContextModuleCompatibility",
            dependencies: [
                .product(name: "Instrumentation", package: "apple-swift-distributed-tracing")
            ],
            path: "Sources/ServiceContextModule"
        ),
        .target(
            name: "InstrumentationBaggage",
            dependencies: [
                .product(name: "Instrumentation", package: "apple-swift-distributed-tracing")
            ]
        ),
        .testTarget(
            name: "ServiceContextTests",
            dependencies: [
                .target(name: "ServiceContextModuleCompatibility"),
                .product(name: "Instrumentation", package: "apple-swift-distributed-tracing"),
            ]
        ),
        .testTarget(
            name: "Service Context Fork Tests",
            dependencies: [
                .target(name: "InstrumentationBaggage")
            ],
            path: "Fork Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro, .test].contains(target.type) {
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

for target in package.targets where target.type == .test {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("ImmutableWeakCaptures"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
        ]
}
