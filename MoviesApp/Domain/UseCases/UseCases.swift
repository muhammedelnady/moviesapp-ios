/**
 * File: UseCases.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import Foundation

public struct GetHeroMovies: Sendable {
    public let repo: any MovieRepository
    public init(repo: any MovieRepository) { self.repo = repo }
    public func call() async -> Resource<[Movie]> { await repo.getHeroMovies() }
}

public struct GetContinueWatching: Sendable {
    public let repo: any MovieRepository
    public init(repo: any MovieRepository) { self.repo = repo }
    public func call() async -> Resource<[Movie]> { await repo.getContinueWatching() }
}

public struct GetTrendingRanked: Sendable {
    public let repo: any MovieRepository
    public init(repo: any MovieRepository) { self.repo = repo }
    public func call() async -> Resource<[Movie]> { await repo.getTrendingRanked() }
}

public struct GetSpatialAudioTracks: Sendable {
    public let repo: any MovieRepository
    public init(repo: any MovieRepository) { self.repo = repo }
    public func call() async -> Resource<[SpatialAudioTrack]> { await repo.getSpatialAudioTracks() }
}

public struct GetRecommended: Sendable {
    public let repo: any MovieRepository
    public init(repo: any MovieRepository) { self.repo = repo }
    public func call() async -> Resource<[Movie]> { await repo.getRecommended() }
}

public struct GetMovieDetails: Sendable {
    public let repo: any MovieRepository
    public init(repo: any MovieRepository) { self.repo = repo }

    public func call(movieId: String) async -> Resource<Movie?> { await repo.getMovieById(movieId) }
}

public struct GetGenreCategories: Sendable {
    public let repo: any MovieRepository
    public init(repo: any MovieRepository) { self.repo = repo }
    public func call() async -> Resource<[CategoryGenre]> { await repo.getGenreCategories() }
}

public struct GetSearchTrends: Sendable {
    public let repo: any MovieRepository
    public init(repo: any MovieRepository) { self.repo = repo }
    public func call() async -> Resource<[SearchTrend]> { await repo.getSearchTrends() }
}

public struct SearchMovies: Sendable {
    public let repo: any MovieRepository
    public init(repo: any MovieRepository) { self.repo = repo }
    public func call(query: String, filter: String) async -> Resource<[Movie]> {
        await repo.searchMovies(query: query, filter: filter)
    }
}

public struct ToggleWatchlist: Sendable {
    public let repo: any MovieRepository
    public init(repo: any MovieRepository) { self.repo = repo }
    public func call(movieId: String) async -> Resource<Void> { await repo.toggleWatchlist(movieId: movieId) }
}

public struct UpdatePlaybackProgress: Sendable {
    public let repo: any MovieRepository
    public init(repo: any MovieRepository) { self.repo = repo }
    public func call(movieId: String, episodeNumber: Int, progress: Float, timestamp: String) async -> Resource<Void> {
        await repo.updatePlaybackProgress(
            movieId: movieId, episodeNumber: episodeNumber, progress: progress, timestamp: timestamp
        )
    }
}

public struct GetSavedUniverses: Sendable {
    public let repo: any MovieRepository
    public init(repo: any MovieRepository) { self.repo = repo }
    public func call() async -> Resource<[Movie]> { await repo.getSavedUniverses() }
}

public struct GetAppSettings: Sendable {
    public let repo: any UserPreferencesRepository
    public init(repo: any UserPreferencesRepository) { self.repo = repo }
    public func call() async -> Resource<AppSettings> { await repo.getAppSettings() }
}

public struct UpdateAppSettings: Sendable {
    public let repo: any UserPreferencesRepository
    public init(repo: any UserPreferencesRepository) { self.repo = repo }

    public func call(themeMode: AppThemeMode) async -> Resource<Void> { await repo.setThemeMode(themeMode) }
    public func call(language: SupportedLanguage) async -> Resource<Void> { await repo.setLanguage(language) }
    public func call(spatialAudioEnabled: Bool) async -> Resource<Void> { await repo.setSpatialAudioEnabled(spatialAudioEnabled) }
    public func call(playbackSpeed: Float) async -> Resource<Void> { await repo.setPlaybackSpeed(playbackSpeed) }
}

public struct GetUserProfile: Sendable {
    public let repo: any UserPreferencesRepository
    public init(repo: any UserPreferencesRepository) { self.repo = repo }
    public func call() async -> Resource<UserProfile> { await repo.getUserProfile() }
}

public typealias GetHeroMoviesUseCase = GetHeroMovies
public typealias GetContinueWatchingUseCase = GetContinueWatching
public typealias GetTrendingRankedUseCase = GetTrendingRanked
public typealias GetSpatialAudioTracksUseCase = GetSpatialAudioTracks
public typealias GetRecommendedUseCase = GetRecommended
public typealias GetMovieDetailsUseCase = GetMovieDetails
public typealias GetGenreCategoriesUseCase = GetGenreCategories
public typealias GetSearchTrendsUseCase = GetSearchTrends
public typealias SearchMoviesUseCase = SearchMovies
public typealias ToggleWatchlistUseCase = ToggleWatchlist
public typealias UpdatePlaybackProgressUseCase = UpdatePlaybackProgress
public typealias GetSavedUniversesUseCase = GetSavedUniverses
public typealias GetAppSettingsUseCase = GetAppSettings
public typealias UpdateAppSettingsUseCase = UpdateAppSettings
public typealias GetUserProfileUseCase = GetUserProfile
