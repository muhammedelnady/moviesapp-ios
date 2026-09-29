/**
 * File: MoviesLargeWidget.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI
import WidgetKit

struct MoviesLargeWidgetView: View {
    var entry: MoviesWidgetEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("SOLARIS ECHO")
                .font(.system(size: 20, weight: .black))
                .foregroundStyle(.white)
            Text("IMAX Enhanced • Dolby Atmos • S1:E1")
                .font(.caption)
                .foregroundStyle(Color.widgetCyan)
            ProgressView(value: 0.68)
                .tint(Color.widgetRed)
            HStack(spacing: 10) {
                Label("Resume S1:E1", systemImage: "play.fill")
                    .font(.caption)
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .background(Color.widgetRed, in: Capsule())
                    .widgetURL(MoviesWidgetLink.resumeEpisode1)
                Spacer(minLength: 0)
            }
            .padding(.top, 2)
            Text("RECENT PICKS")
                .font(.system(size: 10, weight: .heavy))
                .foregroundStyle(.white.opacity(0.6))
                .padding(.top, 2)
            HStack(spacing: 10) {
                pickCard(title: "NEON HORIZON", subtitle: "Sci-Fi • 97%")
                    .widgetURL(MoviesWidgetLink.neonHorizonDetails)
                pickCard(title: "CHRONO MATRIX", subtitle: "Thriller • 95%")
                    .widgetURL(MoviesWidgetLink.chronoMatrixDetails)
            }
            Spacer(minLength: 0)
        }
        .padding()
        .widgetURL(MoviesWidgetLink.home)
    }

    private func pickCard(title: String, subtitle: String) -> some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.caption)
                .fontWeight(.black)
                .foregroundStyle(.white)
            Text(subtitle)
                .font(.caption2)
                .foregroundStyle(.white.opacity(0.65))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(10)
        .background(Color.white.opacity(0.12), in: RoundedRectangle(cornerRadius: 12))
    }
}

struct MoviesLargeWidget: Widget {
    let kind = "MoviesLargeWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: MoviesWidgetProvider()) { _ in
            MoviesLargeWidgetView(entry: MoviesWidgetEntry(date: .now))
                .containerBackground(.black.gradient, for: .widget)
        }
        .configurationDisplayName("Cinema Hub")
        .description("Resume Solaris Echo plus recent Neon Horizon and Chrono Matrix picks.")
        .supportedFamilies([.systemLarge])
    }
}
