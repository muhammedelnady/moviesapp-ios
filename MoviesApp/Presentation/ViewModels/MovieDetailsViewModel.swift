/**
 * File: MovieDetailsViewModel.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import Foundation

@Observable @MainActor
public final class MovieDetailsViewModel {
    public static let tabs = ["Episodes", "More Like This", "Trailers & Extras"]

    public var currentMovieId = "solaris_echo"
    public var movie: Movie?
    public var recommendations: [Movie] = []
    public var selectedTab = "Episodes"
    public var selectedSeason = "Season 1 (8 Episodes)"

    private let movieRepo: any MovieRepository
    private let downloadsRepo: any DownloadsRepository

    public init(repo: any MovieRepository, downloadsRepo: any DownloadsRepository) {
        self.movieRepo = repo
        self.downloadsRepo = downloadsRepo
    }

    public static func preview(movieId: String = "solaris_echo") -> MovieDetailsViewModel {
        let vm = MovieDetailsViewModel(
            repo: PreviewMovieRepository(),
            downloadsRepo: PreviewDownloadsRepository()
        )
        vm.currentMovieId = movieId
        vm.movie = MovieStaticDataSource.movie(id: movieId)
        vm.recommendations = Array(MovieStaticDataSource.allMovies.prefix(4))
        return vm
    }

    public func load() async {
        await refresh()
    }

    public func loadMovie(movieId: String) {
        currentMovieId = movieId
        Task { await refresh() }
    }

    public func selectTab(_ tabName: String) {
        selectedTab = tabName
    }

    public func selectSeason(_ season: String) {
        selectedSeason = season
    }

    public func toggleWatchlist() {
        let id = currentMovieId
        Task {
            await ToggleWatchlist(repo: movieRepo).call(movieId: id)
            await refresh()
        }
    }

    public func downloadEpisode(episodeTitle: String) {
        Task {
            guard let current = (await GetMovieDetails(repo: movieRepo).call(movieId: currentMovieId)).data ?? nil else { return }
            let item = DownloadItem(
                id: "dl_\(Int(Date().timeIntervalSince1970 * 1000))",
                movieId: current.id,
                title: current.title,
                subtitle: episodeTitle,
                formatBadge: "8K Spatial",
                fileSizeText: "5.1 GB",
                posterUrl: current.posterUrl,
                expiryText: "Downloaded • Spatial 360°"
            )
            await downloadsRepo.addDownload(item)
        }
    }

    private func refresh() async {
        async let details = GetMovieDetails(repo: movieRepo).call(movieId: currentMovieId)
        async let recs = GetRecommended(repo: movieRepo).call()
        let (m, r) = await (details, recs)
        if let movieData = m.data, let actualMovie = movieData {
            movie = actualMovie
        } else {
            NSLog("[MoviesApp] details: unknown movieId %@, keeping current", currentMovieId)
        }
        recommendations = r.data ?? []
    }
}
