/**
 * File: MySpaceViewModel.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import Foundation

@Observable @MainActor
public final class MySpaceViewModel {
    public var userProfile = MovieStaticDataSource.userProfile
    public var continueWatching: [Movie] = []
    public var savedUniverses: [Movie] = []
    public var downloads: [DownloadItem] = []
    public var usedStorageGB: Float = 18.4
    public var totalStorageGB: Float = 256.0
    public var selectedSavedFilter = "All Formats"
    public var isVisionProMirrored = false

    private let movieRepo: any MovieRepository
    private let prefsRepo: any UserPreferencesRepository
    private let downloadsRepo: any DownloadsRepository

    public init(
        repo: any MovieRepository,
        prefsRepo: any UserPreferencesRepository,
        downloadsRepo: any DownloadsRepository
    ) {
        self.movieRepo = repo
        self.prefsRepo = prefsRepo
        self.downloadsRepo = downloadsRepo
    }

    public static func preview() -> MySpaceViewModel {
        let vm = MySpaceViewModel(
            repo: PreviewMovieRepository(),
            prefsRepo: PreviewUserPreferencesRepository(),
            downloadsRepo: PreviewDownloadsRepository()
        )
        vm.continueWatching = Array(MovieStaticDataSource.allMovies.prefix(4))
        vm.savedUniverses = Array(MovieStaticDataSource.allMovies.prefix(3))
        vm.downloads = MovieStaticDataSource.initialDownloads
        return vm
    }

    public var storageFraction: Double {
        guard totalStorageGB > 0 else { return 0 }
        return min(1, max(0, Double(usedStorageGB / totalStorageGB)))
    }

    public var filteredSavedUniverses: [Movie] {
        guard selectedSavedFilter != "All Formats" else { return savedUniverses }
        return savedUniverses.filter {
            $0.audioSpec.localizedCaseInsensitiveContains(selectedSavedFilter)
                || $0.genres.contains { $0.localizedCaseInsensitiveContains(selectedSavedFilter) }
        }
    }

    public func load() async {
        async let profile = GetUserProfile(repo: prefsRepo).call()
        async let continuing = GetContinueWatching(repo: movieRepo).call()
        async let saved = GetSavedUniverses(repo: movieRepo).call()
        async let dls = downloadsRepo.getDownloads()
        async let usage = downloadsRepo.getStorageUsage()
        let (p, c, s, d, u) = await (profile, continuing, saved, dls, usage)
        if let prof = p.data { userProfile = prof }
        continueWatching = c.data ?? []
        savedUniverses = s.data ?? []
        downloads = d.data ?? []
        if let usageData = u.data {
            usedStorageGB = usageData.used
            totalStorageGB = usageData.total
        }
    }

    public func selectSavedFilter(_ filter: String) {
        selectedSavedFilter = filter
    }

    public func toggleVisionProMirror() {
        isVisionProMirrored.toggle()
    }

    public func deleteDownload(id: String) {
        Task {
            await downloadsRepo.removeDownload(id: id)
            downloads = (await downloadsRepo.getDownloads()).data ?? []
        }
    }
}
