/**
 * File: ExploreViewModel.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import Foundation

@Observable @MainActor
public final class ExploreViewModel {
    public static let filters = [
        "All", "Spatial 3D", "Cyberpunk", "Deep Space",
        "IMAX Enhanced", "Anime", "Dolby Atmos",
    ]

    public var searchQuery = ""
    public var selectedFilter = "All"
    public var searchResults: [Movie] = []
    public var genreCategories: [CategoryGenre] = []
    public var searchTrends: [SearchTrend] = []
    public var topRankedSpatial: [Movie] = []

    private let movieRepo: any MovieRepository

    public init(repo: any MovieRepository) {
        self.movieRepo = repo
    }

    public static func preview() -> ExploreViewModel {
        let vm = ExploreViewModel(repo: PreviewMovieRepository())
        vm.searchResults = MovieStaticDataSource.allMovies
        vm.genreCategories = MovieStaticDataSource.genreCategories
        vm.searchTrends = MovieStaticDataSource.searchTrends
        vm.topRankedSpatial = MovieStaticDataSource.allMovies.filter(\.isTrending)
        return vm
    }

    public func load() async {
        async let genres = GetGenreCategories(repo: movieRepo).call()
        async let trends = GetSearchTrends(repo: movieRepo).call()
        async let ranked = GetTrendingRanked(repo: movieRepo).call()
        let (g, t, r) = await (genres, trends, ranked)
        genreCategories = g.data ?? []
        searchTrends = t.data ?? []
        topRankedSpatial = r.data ?? []
        await refreshResults()
    }

    public func onQueryChange(_ query: String) {
        searchQuery = query
        Task { await refreshResults() }
    }

    public func onFilterSelect(_ filter: String) {
        selectedFilter = filter
        Task { await refreshResults() }
    }

    public func onTrendClick(_ trendQuery: String) {
        onQueryChange(trendQuery)
    }

    public func refreshResults() async {
        searchResults = await SearchMovies(repo: movieRepo)
            .call(query: searchQuery, filter: selectedFilter).data ?? []
    }
}
