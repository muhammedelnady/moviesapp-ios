/**
 * File: RepositoryImpls.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import Foundation
import SwiftData

public actor PreviewMovieRepository: MovieRepository {
    private struct PlaybackState: Sendable {
        var episodeNumber: Int
        var progress: Float
        var timestamp: String
    }

    private static let continueWatchingIDs = ["neon_rim_nightfall", "singularity_horizon", "shadow_protocol", "solaris_echo"]
    private static let recommendedIDs = ["replicant_dawn", "neural_noir", "aero_city_2088", "cold_sleep_0"]
    private static let defaultSavedIDs = ["cold_sleep_0", "aero_city_2088", "neural_noir"]

    private var watchlistIDs: Set<String>
    private var progressByID: [String: PlaybackState]

    public init(watchlist: Set<String> = [], progress: [String: (episode: Int, progress: Float, timestamp: String)] = [:]) {
        self.watchlistIDs = watchlist
        self.progressByID = progress.mapValues { PlaybackState(episodeNumber: $0.episode, progress: $0.progress, timestamp: $0.timestamp) }
    }

    public func getHeroMovies() async -> Resource<[Movie]> {
        .success(applyingWatchlist(MovieStaticDataSource.allMovies.filter(\.isHero)))
    }

    public func getContinueWatching() async -> Resource<[Movie]> {
        .success(MovieStaticDataSource.allMovies
            .filter { Self.continueWatchingIDs.contains($0.id) }
            .map { movie in
                var copy = movie
                if let state = progressByID[movie.id] {
                    copy.durationText = "\(Int(state.progress * 100))% • \(state.timestamp)"
                }
                copy.isInWatchlist = watchlistIDs.contains(movie.id)
                return copy
            })
    }

    public func getTrendingRanked() async -> Resource<[Movie]> {
        .success(applyingWatchlist(
            MovieStaticDataSource.allMovies
                .filter(\.isTrending)
                .sorted { $0.rank < $1.rank }
        ))
    }

    public func getSpatialAudioTracks() async -> Resource<[SpatialAudioTrack]> {
        .success(MovieStaticDataSource.spatialAudioTracks)
    }

    public func getRecommended() async -> Resource<[Movie]> {
        .success(applyingWatchlist(
            MovieStaticDataSource.allMovies.filter { Self.recommendedIDs.contains($0.id) }
        ))
    }

    public func getMovieById(_ id: String) async -> Resource<Movie?> {
        guard var found = MovieStaticDataSource.allMovies.first(where: { $0.id == id }) else {
            return .success(nil)
        }
        found.isInWatchlist = watchlistIDs.contains(id)
        if let state = progressByID[id] {
            found.episodes = found.episodes.map { episode in
                guard episode.episodeNumber == state.episodeNumber else { return episode }
                var copy = episode
                copy.progressFraction = state.progress
                copy.resumeTimestamp = state.timestamp
                return copy
            }
        }
        return .success(found)
    }

    public func getGenreCategories() async -> Resource<[CategoryGenre]> {
        .success(MovieStaticDataSource.genreCategories)
    }

    public func getSearchTrends() async -> Resource<[SearchTrend]> {
        .success(MovieStaticDataSource.searchTrends)
    }

    public func searchMovies(query: String, filter: String) async -> Resource<[Movie]> {
        let cleanQuery = query.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        return .success(applyingWatchlist(
            MovieStaticDataSource.allMovies.filter { movie in
                let matchesQuery = cleanQuery.isEmpty
                    || movie.title.lowercased().contains(cleanQuery)
                    || movie.synopsis.lowercased().contains(cleanQuery)
                    || movie.genres.contains { $0.lowercased().contains(cleanQuery) }
                return matchesQuery && Self.matchesFilter(movie, filter: filter)
            }
        ))
    }

    public func getSavedUniverses() async -> Resource<[Movie]> {
        if watchlistIDs.isEmpty {
            return .success(MovieStaticDataSource.allMovies
                .filter { Self.defaultSavedIDs.contains($0.id) }
                .map { movie in var copy = movie; copy.isInWatchlist = true; return copy })
        }
        return .success(MovieStaticDataSource.allMovies
            .filter { watchlistIDs.contains($0.id) }
            .map { movie in var copy = movie; copy.isInWatchlist = true; return copy })
    }

    public func toggleWatchlist(movieId: String) async -> Resource<Void> {
        guard MovieStaticDataSource.allMovies.contains(where: { $0.id == movieId }) else { return .success(()) }
        if watchlistIDs.contains(movieId) {
            watchlistIDs.remove(movieId)
        } else {
            watchlistIDs.insert(movieId)
        }
        return .success(())
    }

    public func updatePlaybackProgress(movieId: String, episodeNumber: Int, progress: Float, timestamp: String) async -> Resource<Void> {
        progressByID[movieId] = PlaybackState(episodeNumber: episodeNumber, progress: progress, timestamp: timestamp)
        return .success(())
    }

    public func isInWatchlist(_ movieId: String) async -> Resource<Bool> {
        .success(watchlistIDs.contains(movieId))
    }

    private func applyingWatchlist(_ movies: [Movie]) -> [Movie] {
        movies.map { movie in
            var copy = movie
            copy.isInWatchlist = watchlistIDs.contains(movie.id)
            return copy
        }
    }

    private static func matchesFilter(_ movie: Movie, filter: String) -> Bool {
        switch filter.lowercased() {
        case "all", "": return true
        case "spatial 3d": return movie.isSpatial3D
        case "cyberpunk": return movie.genres.contains { $0.range(of: "cyber", options: .caseInsensitive) != nil }
        case "deep space": return movie.genres.contains { $0.range(of: "space", options: .caseInsensitive) != nil }
        case "imax enhanced": return movie.audioSpec.range(of: "imax", options: .caseInsensitive) != nil
        case "anime": return movie.genres.contains { $0.range(of: "anime", options: .caseInsensitive) != nil }
        case "dolby atmos": return movie.audioSpec.range(of: "atmos", options: .caseInsensitive) != nil
        case "award winning": return movie.matchPercentage >= 95
        default: return true
        }
    }
}

public actor PreviewUserPreferencesRepository: UserPreferencesRepository {
    private var settings: AppSettings

    public init(settings: AppSettings = AppSettings()) {
        self.settings = settings
    }

    public func getAppSettings() async -> Resource<AppSettings> { .success(settings) }

    public func setThemeMode(_ mode: AppThemeMode) async -> Resource<Void> {
        settings.themeMode = mode
        return .success(())
    }

    public func setLanguage(_ language: SupportedLanguage) async -> Resource<Void> {
        settings.language = language
        return .success(())
    }

    public func setSpatialAudioEnabled(_ enabled: Bool) async -> Resource<Void> {
        settings.isSpatialAudioActive = enabled
        return .success(())
    }

    public func setPlaybackSpeed(_ speed: Float) async -> Resource<Void> {
        settings.playbackSpeed = speed
        return .success(())
    }

    public func getUserProfile() async -> Resource<UserProfile> {
        .success(MovieStaticDataSource.userProfile)
    }
}

public actor PreviewDownloadsRepository: DownloadsRepository {
    private var stored: [DownloadItem]

    public init(stored: [DownloadItem] = []) {
        self.stored = stored
    }

    public func getDownloads() async -> Resource<[DownloadItem]> {
        .success(stored.isEmpty ? MovieStaticDataSource.initialDownloads : stored)
    }

    public func addDownload(_ item: DownloadItem) async -> Resource<Void> {
        stored.removeAll { $0.id == item.id }
        stored.append(item)
        return .success(())
    }

    public func removeDownload(id: String) async -> Resource<Void> {
        stored.removeAll { $0.id == id }
        return .success(())
    }

    public func getStorageUsage() async -> Resource<(used: Float, total: Float)> {
        .success((18.4, 256.0))
    }
}

public enum SwiftDataBridge {
    @MainActor
    public static func loadWatchlistIDs(from context: ModelContext) throws -> Set<String> {
        Set(try AppStore.fetchWatchlist(context).map(\.movieId))
    }

    @MainActor
    public static func saveWatchlistIDs(_ ids: Set<String>, into context: ModelContext) throws {
        let existing = try AppStore.fetchWatchlist(context)
        for entry in existing where !ids.contains(entry.movieId) {
            context.delete(entry)
        }
        let known = Set(existing.map(\.movieId))
        for id in ids where !known.contains(id) {
            context.insert(WatchlistEntry(movieId: id))
        }
        try context.save()
    }

    @MainActor
    public static func loadDownloads(from context: ModelContext) throws -> [DownloadItem] {
        try AppStore.fetchDownloads(context).map {
            DownloadItem(
                id: $0.id, movieId: $0.movieId, title: $0.title, subtitle: $0.subtitle,
                formatBadge: $0.formatBadge, fileSizeText: $0.fileSizeText,
                posterUrl: $0.posterUrl, expiryText: $0.expiryText
            )
        }
    }
}
