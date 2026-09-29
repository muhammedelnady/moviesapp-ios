/**
 * File: HomeViewModel.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import Foundation

@Observable @MainActor
public final class HomeViewModel {
    public var heroMovies: [Movie] = []
    public var continueWatching: [Movie] = []
    public var trendingRanked: [Movie] = []
    public var spatialAudioTracks: [SpatialAudioTrack] = []
    public var recommendedMovies: [Movie] = []
    public var heroIndex = 0
    public var isAutoLooping = true

    private let movieRepo: any MovieRepository
    private var carouselRunning = false
    private var loadedOnce = false

    public init(repo: any MovieRepository) {
        self.movieRepo = repo
    }

    public static func preview() -> HomeViewModel {
        let vm = HomeViewModel(repo: PreviewMovieRepository())
        vm.heroMovies = MovieStaticDataSource.heroMovies
        vm.continueWatching = Array(MovieStaticDataSource.allMovies.prefix(4))
        vm.trendingRanked = MovieStaticDataSource.allMovies.filter(\.isTrending)
        vm.spatialAudioTracks = MovieStaticDataSource.spatialAudioTracks
        vm.recommendedMovies = Array(MovieStaticDataSource.allMovies.prefix(4))
        return vm
    }

    public func load() async {
        async let heroes = GetHeroMovies(repo: movieRepo).call()
        async let continuing = GetContinueWatching(repo: movieRepo).call()
        async let trending = GetTrendingRanked(repo: movieRepo).call()
        async let tracks = GetSpatialAudioTracks(repo: movieRepo).call()
        async let recommended = GetRecommended(repo: movieRepo).call()
        let (h, c, t, s, r) = await (heroes, continuing, trending, tracks, recommended)
        heroMovies = h.data ?? []
        continueWatching = c.data ?? []
        trendingRanked = t.data ?? []
        spatialAudioTracks = s.data ?? []
        recommendedMovies = r.data ?? []
        heroIndex = heroMovies.isEmpty ? 0 : min(heroIndex, heroMovies.count - 1)
        loadedOnce = true
        startHeroCarouselLoop()
    }

    public var currentHero: Movie? {
        guard !heroMovies.isEmpty else { return nil }
        return heroMovies[heroIndex % heroMovies.count]
    }

    public func selectHero(index: Int) {
        guard heroMovies.indices.contains(index) else { return }
        heroIndex = index
    }

    public func selectHeroIndex(_ index: Int) {
        selectHero(index: index)
    }

    public func toggleWatchlist(movieId: String) {
        Task {
            await ToggleWatchlist(repo: movieRepo).call(movieId: movieId)
            await refreshWatchlistState()
        }
    }

    private func refreshWatchlistState() async {
        async let heroes = GetHeroMovies(repo: movieRepo).call()
        async let continuing = GetContinueWatching(repo: movieRepo).call()
        async let trending = GetTrendingRanked(repo: movieRepo).call()
        async let recommended = GetRecommended(repo: movieRepo).call()
        let (h, c, t, r) = await (heroes, continuing, trending, recommended)
        heroMovies = h.data ?? []
        continueWatching = c.data ?? []
        trendingRanked = t.data ?? []
        recommendedMovies = r.data ?? []
    }

    private func startHeroCarouselLoop() {
        guard isAutoLooping, !carouselRunning else { return }
        carouselRunning = true
        Task { [weak self] in
            while true {
                try? await Task.sleep(nanoseconds: 4_500_000_000)
                if Task.isCancelled { return }
                guard let self else { return }
                await self.tickCarousel()
            }
        }
    }

    private func tickCarousel() {
        guard isAutoLooping, heroMovies.count > 1 else { return }
        heroIndex = (heroIndex + 1) % heroMovies.count
    }
}
