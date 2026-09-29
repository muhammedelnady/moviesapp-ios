import XCTest
@testable import MoviesApp

final class StaticDataTests: XCTestCase {
    func testCatalogCounts() {
        XCTAssertEqual(MovieStaticDataSource.allMovies.count, 14)
        XCTAssertEqual(MovieStaticDataSource.heroMovies.count, 3)
        XCTAssertEqual(MovieStaticDataSource.spatialAudioTracks.count, 3)
        XCTAssertEqual(MovieStaticDataSource.searchTrends.count, 4)
    }

    func testHeroIDs() {
        XCTAssertEqual(MovieStaticDataSource.allMovies.first?.id, "solaris_echo")
        XCTAssertNotNil(MovieStaticDataSource.movie(id: "neon_horizon"))
    }
}
