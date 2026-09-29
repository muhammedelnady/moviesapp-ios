/**
 * File: DIContainer.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import Foundation

@Observable @MainActor
public final class DIContainer {
    public let movieRepository: any MovieRepository
    public let userPreferencesRepository: any UserPreferencesRepository
    public let downloadsRepository: any DownloadsRepository

    public init(
        movieRepository: any MovieRepository,
        userPreferencesRepository: any UserPreferencesRepository,
        downloadsRepository: any DownloadsRepository
    ) {
        self.movieRepository = movieRepository
        self.userPreferencesRepository = userPreferencesRepository
        self.downloadsRepository = downloadsRepository
    }

    public static func preview() -> DIContainer {
        DIContainer(
            movieRepository: PreviewMovieRepository(),
            userPreferencesRepository: PreviewUserPreferencesRepository(),
            downloadsRepository: PreviewDownloadsRepository()
        )
    }

    public static func live() -> DIContainer {
        DIContainer(
            movieRepository: PreviewMovieRepository(),
            userPreferencesRepository: PreviewUserPreferencesRepository(),
            downloadsRepository: PreviewDownloadsRepository()
        )
    }

    public func makeHomeViewModel() -> HomeViewModel {
        HomeViewModel(repo: movieRepository)
    }

    public func makeExploreViewModel() -> ExploreViewModel {
        ExploreViewModel(repo: movieRepository)
    }

    public func makeMovieDetailsViewModel() -> MovieDetailsViewModel {
        MovieDetailsViewModel(repo: movieRepository, downloadsRepo: downloadsRepository)
    }

    public func makePlayerViewModel() -> PlayerViewModel {
        PlayerViewModel(repo: movieRepository)
    }

    public func makeMySpaceViewModel() -> MySpaceViewModel {
        MySpaceViewModel(
            repo: movieRepository,
            prefsRepo: userPreferencesRepository,
            downloadsRepo: downloadsRepository
        )
    }

    public func makeAppThemeViewModel() -> AppThemeViewModel {
        AppThemeViewModel(repo: userPreferencesRepository)
    }
}
