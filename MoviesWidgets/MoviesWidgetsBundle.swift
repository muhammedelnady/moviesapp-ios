/**
 * File: MoviesWidgetsBundle.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI
import WidgetKit

@main
struct MoviesWidgetsBundle: WidgetBundle {
    var body: some Widget {
        MoviesSmallWidget()
        MoviesMediumWidget()
        MoviesLargeWidget()
    }
}
