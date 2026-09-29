/**
 * File: MoviesSmallWidget.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI
import WidgetKit

struct MoviesSmallWidgetView: View {
    var entry: MoviesWidgetEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("SOLARIS ECHO")
                .font(.system(size: 15, weight: .black))
                .foregroundStyle(.white)
            Text("Resume S1:E1 • 38:14")
                .font(.caption)
                .foregroundStyle(.white.opacity(0.7))
            Spacer(minLength: 0)
            HStack {
                Spacer(minLength: 0)
                WidgetPlayButton()
            }
        }
        .padding()
        .widgetURL(MoviesWidgetLink.resumeEpisode1)
    }
}

struct MoviesSmallWidget: Widget {
    let kind = "MoviesSmallWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: MoviesWidgetProvider()) { _ in
            MoviesSmallWidgetView(entry: MoviesWidgetEntry(date: .now))
                .containerBackground(.black.gradient, for: .widget)
        }
        .configurationDisplayName("Quick Resume")
        .description("Resume Solaris Echo S1:E1 in the Movies app.")
        .supportedFamilies([.systemSmall])
    }
}
