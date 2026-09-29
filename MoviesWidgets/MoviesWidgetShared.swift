/**
 * File: MoviesWidgetShared.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI
import WidgetKit

enum MoviesWidgetLink {
    static let resumeEpisode1 = URL(string: "moviesapp://player/solaris_echo?episode=1")!
    static let nextEpisode2 = URL(string: "moviesapp://player/solaris_echo?episode=2")!
    static let home = URL(string: "moviesapp://home")!
    static let neonHorizonDetails = URL(string: "moviesapp://movie_details/neon_horizon")!
    static let chronoMatrixDetails = URL(string: "moviesapp://movie_details/chrono_matrix")!
}

struct MoviesWidgetEntry: TimelineEntry {
    let date: Date
}

struct MoviesWidgetProvider: TimelineProvider {
    func placeholder(in context: Context) -> MoviesWidgetEntry {
        MoviesWidgetEntry(date: .now)
    }

    func getSnapshot(in context: Context, completion: @escaping (MoviesWidgetEntry) -> Void) {
        completion(MoviesWidgetEntry(date: .now))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<MoviesWidgetEntry>) -> Void) {
        let entry = MoviesWidgetEntry(date: .now)
        let refresh = Calendar.current.date(byAdding: .day, value: 1, to: .now)
            ?? .now.addingTimeInterval(86_400)
        completion(Timeline(entries: [entry], policy: .after(refresh)))
    }
}

extension Color {
    static let widgetRed = Color(red: 0xE5 / 255.0, green: 0x09 / 255.0, blue: 0x14 / 255.0)
    static let widgetCyan = Color(red: 0x06 / 255.0, green: 0xB6 / 255.0, blue: 0xD4 / 255.0)
    static let widgetPurple = Color(red: 0x93 / 255.0, green: 0x33 / 255.0, blue: 0xEA / 255.0)
}

struct WidgetPlayButton: View {
    var body: some View {
        Image(systemName: "play.fill")
            .font(.system(size: 14, weight: .bold))
            .foregroundStyle(.white)
            .frame(width: 36, height: 36)
            .background(Color.widgetRed, in: Circle())
    }
}
