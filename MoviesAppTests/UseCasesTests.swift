import XCTest
@testable import MoviesApp

final class UseCasesTests: XCTestCase {
    func testSearchFilters() async {
        let repo = PreviewMovieRepository()
        let results = (await SearchMovies(repo: repo).call(query: "solaris", filter: "All")).data ?? []
        XCTAssertEqual(results.count, 1)
        XCTAssertEqual(results.first?.id, "solaris_echo")
    }

    func testToggleWatchlist() async {
        let repo = PreviewMovieRepository()
        _ = await ToggleWatchlist(repo: repo).call(movieId: "neon_horizon")
        let isSaved = (await repo.isInWatchlist("neon_horizon")).data ?? false
        XCTAssertTrue(isSaved)
    }

    func testHeroMovies() async {
        let repo = PreviewMovieRepository()
        let heroes = (await GetHeroMovies(repo: repo).call()).data ?? []
        XCTAssertEqual(heroes.count, 3)
        XCTAssertTrue(heroes.allSatisfy(\.isHero))
    }

    func testContinueWatching() async {
        let repo = PreviewMovieRepository()
        let list = (await GetContinueWatching(repo: repo).call()).data ?? []
        XCTAssertEqual(list.count, 4)
        XCTAssertEqual(list.map(\.id), ["solaris_echo", "neon_rim_nightfall", "singularity_horizon", "shadow_protocol"])
    }

    func testTrendingRanked() async {
        let repo = PreviewMovieRepository()
        let trending = (await GetTrendingRanked(repo: repo).call()).data ?? []
        XCTAssertEqual(trending.count, 5)
        XCTAssertTrue(trending.allSatisfy(\.isTrending))
        XCTAssertEqual(trending.map(\.rank), trending.map(\.rank).sorted())
    }

    func testRecommended() async {
        let repo = PreviewMovieRepository()
        let recs = (await GetRecommended(repo: repo).call()).data ?? []
        XCTAssertEqual(recs.count, 4)
        XCTAssertEqual(recs.map(\.id), ["replicant_dawn", "neural_noir", "aero_city_2088", "cold_sleep_0"])
    }

    func testMovieDetailsAndUnknown() async {
        let repo = PreviewMovieRepository()
        let found = (await GetMovieDetails(repo: repo).call(movieId: "solaris_echo")).data ?? nil
        XCTAssertEqual(found?.id, "solaris_echo")
        XCTAssertEqual(found?.episodes.count, 3)
        // Unknown IDs return nil (never a silent wrong movie); callers log + route Home.
        let missing = (await GetMovieDetails(repo: repo).call(movieId: "unknown_xyz")).data ?? nil
        XCTAssertNil(missing)
    }

    func testGenresAndTrends() async {
        let repo = PreviewMovieRepository()
        let genres = (await GetGenreCategories(repo: repo).call()).data ?? []
        let trends = (await GetSearchTrends(repo: repo).call()).data ?? []
        let tracks = (await GetSpatialAudioTracks(repo: repo).call()).data ?? []
        XCTAssertEqual(genres.count, 4)
        XCTAssertEqual(trends.count, 4)
        XCTAssertEqual(tracks.count, 3)
    }

    func testSearchEmptyReturnsAll() async {
        let repo = PreviewMovieRepository()
        let all = (await SearchMovies(repo: repo).call(query: "", filter: "All")).data ?? []
        XCTAssertEqual(all.count, 14)
    }

    func testSearchCyberpunkFilter() async {
        let repo = PreviewMovieRepository()
        let results = (await SearchMovies(repo: repo).call(query: "", filter: "Cyberpunk")).data ?? []
        // Substring match mirrors Android: "Cyberpunk" + "Cybernetic" genres.
        XCTAssertEqual(results.count, 5)
    }

    func testSavedUniversesDefaultAndAfterToggle() async {
        let repo = PreviewMovieRepository()
        let initial = (await GetSavedUniverses(repo: repo).call()).data ?? []
        // Catalog order (filter preserves allMovies order), mirroring Android.
        XCTAssertEqual(initial.map(\.id), ["neural_noir", "aero_city_2088", "cold_sleep_0"])
        _ = await ToggleWatchlist(repo: repo).call(movieId: "neon_horizon")
        let saved = (await GetSavedUniverses(repo: repo).call()).data ?? []
        XCTAssertEqual(saved.map(\.id), ["neon_horizon"])
    }

    func testToggleTwiceRemoves() async {
        let repo = PreviewMovieRepository()
        _ = await ToggleWatchlist(repo: repo).call(movieId: "neon_horizon")
        _ = await ToggleWatchlist(repo: repo).call(movieId: "neon_horizon")
        let isSaved = (await repo.isInWatchlist("neon_horizon")).data ?? false
        XCTAssertFalse(isSaved)
    }

    func testPlaybackProgressOverlays() async {
        let repo = PreviewMovieRepository()
        _ = await UpdatePlaybackProgress(repo: repo).call(movieId: "solaris_echo", episodeNumber: 2, progress: 0.5, timestamp: "12:00")
        let details = (await GetMovieDetails(repo: repo).call(movieId: "solaris_echo")).data ?? nil
        let ep2 = details?.episodes.first { $0.episodeNumber == 2 }
        XCTAssertEqual(ep2?.progressFraction, 0.5)
        XCTAssertEqual(ep2?.resumeTimestamp, "12:00")
        let continuing = (await GetContinueWatching(repo: repo).call()).data ?? []
        XCTAssertEqual(continuing.first { $0.id == "solaris_echo" }?.durationText, "50% • 12:00")
    }

    func testAppSettingsAndProfile() async {
        let prefs = PreviewUserPreferencesRepository()
        let initial = (await GetAppSettings(repo: prefs).call()).data ?? AppSettings()
        XCTAssertEqual(initial.themeMode, .dark)
        XCTAssertEqual(initial.language, .english)
        _ = await UpdateAppSettings(repo: prefs).call(themeMode: .light)
        _ = await UpdateAppSettings(repo: prefs).call(language: .arabic)
        _ = await UpdateAppSettings(repo: prefs).call(spatialAudioEnabled: false)
        _ = await UpdateAppSettings(repo: prefs).call(playbackSpeed: 1.5)
        let updated = (await GetAppSettings(repo: prefs).call()).data ?? AppSettings()
        XCTAssertEqual(updated.themeMode, .light)
        XCTAssertEqual(updated.language, .arabic)
        XCTAssertFalse(updated.isSpatialAudioActive)
        XCTAssertEqual(updated.playbackSpeed, 1.5)
        let profile = (await GetUserProfile(repo: prefs).call()).data ?? MovieStaticDataSource.userProfile
        XCTAssertEqual(profile.name, "Alex Vance")
    }

    func testDownloadsAndStorage() async {
        let downloads = PreviewDownloadsRepository()
        let initial = (await downloads.getDownloads()).data ?? []
        XCTAssertEqual(initial.count, 2)
        let item = DownloadItem(
            id: "dl_test", movieId: "neon_horizon", title: "Neon Horizon",
            subtitle: "Test", formatBadge: "4K", fileSizeText: "1.0 GB",
            posterUrl: "u", expiryText: "Expires soon"
        )
        _ = await downloads.addDownload(item)
        // Mirrors Android: once stored rows exist, defaults are replaced.
        let afterAdd = (await downloads.getDownloads()).data ?? []
        XCTAssertEqual(afterAdd.count, 1)
        XCTAssertEqual(afterAdd.first?.id, "dl_test")
        _ = await downloads.removeDownload(id: "dl_test")
        let afterRemove = (await downloads.getDownloads()).data ?? []
        XCTAssertEqual(afterRemove.count, 2)
        let usage = (await downloads.getStorageUsage()).data ?? (used: 0, total: 0)
        XCTAssertEqual(usage.used, 18.4)
        XCTAssertEqual(usage.total, 256.0)
    }
}
