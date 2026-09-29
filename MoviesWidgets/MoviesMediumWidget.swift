/**
 * File: MoviesMediumWidget.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI
import WidgetKit

struct MoviesMediumWidgetView: View {
    var entry: MoviesWidgetEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("SOLARIS ECHO")
                .font(.system(size: 15, weight: .black))
                .foregroundStyle(.white)
            Text("S1:E1 • The Resonance Fold (360° Atmos)")
                .font(.caption)
                .foregroundStyle(.white.opacity(0.8))
                .lineLimit(1)
            Text("38:14 / 54m (68%)")
                .font(.caption2)
                .foregroundStyle(.white.opacity(0.6))
            ProgressView(value: 0.68)
                .tint(Color.widgetRed)
            Spacer(minLength: 0)
            HStack(spacing: 10) {
                Label("Play", systemImage: "play.fill")
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.widgetRed, in: Capsule())
                    .widgetURL(MoviesWidgetLink.resumeEpisode1)
                Label("Next", systemImage: "forward.fill")
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Color.white.opacity(0.2), in: Capsule())
                    .widgetURL(MoviesWidgetLink.nextEpisode2)
                Spacer(minLength: 0)
            }
        }
        .padding()
        .widgetURL(MoviesWidgetLink.resumeEpisode1)
    }
}

struct MoviesMediumWidget: Widget {
    let kind = "MoviesMediumWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: MoviesWidgetProvider()) { _ in
            MoviesMediumWidgetView(entry: MoviesWidgetEntry(date: .now))
                .containerBackground(.black.gradient, for: .widget)
        }
        .configurationDisplayName("Now Playing")
        .description("Solaris Echo playback progress with play and next-episode shortcuts.")
        .supportedFamilies([.systemMedium])
    }
}
