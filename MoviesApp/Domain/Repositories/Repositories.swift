/**
 * File: Repositories.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import Foundation

public protocol MovieRepository: Sendable {
    func getHeroMovies() async -> Resource<[Movie]>
    func getContinueWatching() async -> Resource<[Movie]>
    func getTrendingRanked() async -> Resource<[Movie]>
    func getSpatialAudioTracks() async -> Resource<[SpatialAudioTrack]>
    func getRecommended() async -> Resource<[Movie]>
    func getMovieById(_ id: String) async -> Resource<Movie?>
    func getGenreCategories() async -> Resource<[CategoryGenre]>
    func getSearchTrends() async -> Resource<[SearchTrend]>
    func searchMovies(query: String, filter: String) async -> Resource<[Movie]>
    func getSavedUniverses() async -> Resource<[Movie]>
    func toggleWatchlist(movieId: String) async -> Resource<Void>
    func updatePlaybackProgress(movieId: String, episodeNumber: Int, progress: Float, timestamp: String) async -> Resource<Void>
    func isInWatchlist(_ movieId: String) async -> Resource<Bool>
}

public protocol UserPreferencesRepository: Sendable {
    func getAppSettings() async -> Resource<AppSettings>
    func setThemeMode(_ mode: AppThemeMode) async -> Resource<Void>
    func setLanguage(_ language: SupportedLanguage) async -> Resource<Void>
    func setSpatialAudioEnabled(_ enabled: Bool) async -> Resource<Void>
    func setPlaybackSpeed(_ speed: Float) async -> Resource<Void>
    func getUserProfile() async -> Resource<UserProfile>
}

public protocol DownloadsRepository: Sendable {
    func getDownloads() async -> Resource<[DownloadItem]>
    func addDownload(_ item: DownloadItem) async -> Resource<Void>
    func removeDownload(id: String) async -> Resource<Void>

    func getStorageUsage() async -> Resource<(used: Float, total: Float)>
}
