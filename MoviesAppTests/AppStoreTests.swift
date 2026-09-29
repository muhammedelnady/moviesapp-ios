import XCTest
@testable import MoviesApp
import SwiftData

final class AppStoreTests: XCTestCase {
    func testWatchlistOrdering() async throws {
        let store = try AppStore.container(inMemory: true)
        let ctx = ModelContext(store)
        ctx.insert(WatchlistEntry(movieId: "a", addedAt: .distantPast))
        ctx.insert(WatchlistEntry(movieId: "b", addedAt: .now))
        try ctx.save()
        let list = try AppStore.fetchWatchlist(ctx)
        XCTAssertEqual(list.map(\.movieId), ["b", "a"])
    }
}
