/**
 * File: MoviesApp.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI

#if SPM_FALLBACK
@main struct MoviesAppApp: App {
    var body: some Scene { WindowGroup { Text("MoviesApp") } }
}
#else
@main struct MoviesAppApp: App {
    @State private var container = DIContainer.live()
    @State private var path: [Route] = []

    var body: some Scene {
        WindowGroup {
            ContentView(path: $path, container: container)
                .environment(container)
        }
    }
}
#endif
