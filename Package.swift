// swift-tools-version: 5.9
// FALLBACK ONLY — the source of truth is MoviesApp.xcodeproj + SPM
// (see README.md). This manifest exists so `swift build` / `swift test`
// can verify without resolving Xcode packages.
// It intentionally declares zero external dependencies.

import PackageDescription

let package = Package(
    name: "MoviesApp",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),
    ],
    targets: [
        // Library carrying Domain models so `swift test` can
        // `@testable import MoviesApp` (Xcode app host provides the
        // same module name from the MoviesApp app target).
        .target(
            name: "MoviesApp",
            path: "MoviesApp",
            sources: ["Domain/Models", "Domain/Repositories", "Domain/UseCases", "Domain/agent", "Data/Static", "Data/Local", "Data/Repositories", "Theme", "Presentation/Navigation", "Presentation/Components", "Presentation/ViewModels", "Presentation/Screens", "Presentation/DI"]
        ),
        .executableTarget(
            name: "MoviesAppApp",
            dependencies: ["MoviesApp"],
            path: "MoviesApp/App",
            // ContentView is Xcode-only (same-module app shell); the fallback
            // executable keeps compiling without it. MoviesApp.swift switches
            // on SPM_FALLBACK (see swiftSettings below) for the same reason.
            exclude: ["ContentView.swift"],
            swiftSettings: [.define("SPM_FALLBACK")]
        ),
        // WidgetKit extension sources, compilable dependency-free. The @main
        // bundle is Xcode-only (an appex needs the MoviesWidgets target from
        // MoviesApp.xcodeproj), so it is excluded here; the provider, entry,
        // and 3 widget views still compile under `swift build`.
        // Localizable.xcstrings and MoviesAppUITests are Xcode-only: string
        // catalogs and XCUITest bundles need xcodebuild + simulator.
        .target(
            name: "MoviesWidgets",
            path: "MoviesWidgets",
            exclude: ["MoviesWidgetsBundle.swift", "Info.plist"]
        ),
        .testTarget(
            name: "MoviesAppTests",
            dependencies: ["MoviesApp"],
            path: "MoviesAppTests"
        ),
    ]
)
