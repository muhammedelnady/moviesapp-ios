/**
 * File: AppStore.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import Foundation
import SwiftData

@Model
final class WatchlistEntry {
    @Attribute(.unique) var movieId: String
    var addedAt: Date

    init(movieId: String, addedAt: Date = .now) {
        self.movieId = movieId
        self.addedAt = addedAt
    }
}

@Model
final class PlaybackProgress {
    @Attribute(.unique) var movieId: String
    var episodeNumber: Int
    var progress: Double
    var timestamp: String
    var lastWatchedAt: Date

    init(
        movieId: String,
        episodeNumber: Int = 1,
        progress: Double = 0.0,
        timestamp: String = "00:00",
        lastWatchedAt: Date = .now
    ) {
        self.movieId = movieId
        self.episodeNumber = episodeNumber
        self.progress = progress
        self.timestamp = timestamp
        self.lastWatchedAt = lastWatchedAt
    }
}

@Model
final class DownloadEntry {
    @Attribute(.unique) var id: String
    var movieId: String
    var title: String
    var subtitle: String
    var formatBadge: String
    var fileSizeText: String
    var posterUrl: String
    var expiryText: String
    var downloadedAt: Date

    init(
        id: String,
        movieId: String,
        title: String = "",
        subtitle: String = "",
        formatBadge: String = "",
        fileSizeText: String = "",
        posterUrl: String = "",
        expiryText: String = "",
        downloadedAt: Date = .now
    ) {
        self.id = id
        self.movieId = movieId
        self.title = title
        self.subtitle = subtitle
        self.formatBadge = formatBadge
        self.fileSizeText = fileSizeText
        self.posterUrl = posterUrl
        self.expiryText = expiryText
        self.downloadedAt = downloadedAt
    }
}

@Model
final class AppSetting {
    @Attribute(.unique) var key: String
    var value: String

    init(key: String, value: String) {
        self.key = key
        self.value = value
    }
}

enum AppStore {
    static func container(inMemory: Bool = false) throws -> ModelContainer {
        let schema = Schema([
            WatchlistEntry.self,
            PlaybackProgress.self,
            DownloadEntry.self,
            AppSetting.self,
        ])
        let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: inMemory)
        return try ModelContainer(for: schema, configurations: [configuration])
    }

    static func fetchWatchlist(_ context: ModelContext) throws -> [WatchlistEntry] {
        try context.fetch(FetchDescriptor<WatchlistEntry>(
            sortBy: [SortDescriptor(\.addedAt, order: .reverse)]
        ))
    }

    static func fetchPlaybackHistory(_ context: ModelContext) throws -> [PlaybackProgress] {
        try context.fetch(FetchDescriptor<PlaybackProgress>(
            sortBy: [SortDescriptor(\.lastWatchedAt, order: .reverse)]
        ))
    }

    static func fetchDownloads(_ context: ModelContext) throws -> [DownloadEntry] {
        try context.fetch(FetchDescriptor<DownloadEntry>(
            sortBy: [SortDescriptor(\.downloadedAt, order: .reverse)]
        ))
    }

    static func fetchSetting(_ context: ModelContext, key: String) throws -> AppSetting? {
        var descriptor = FetchDescriptor<AppSetting>(predicate: #Predicate { $0.key == key })
        descriptor.fetchLimit = 1
        return try context.fetch(descriptor).first
    }
}
