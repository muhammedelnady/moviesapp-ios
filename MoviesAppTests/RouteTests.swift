import XCTest
@testable import MoviesApp

final class RouteTests: XCTestCase {
    func testParsePlayerWithEpisode() {
        XCTAssertEqual(parseDeepLink("player/solaris_echo?episode=2"), .player(id: "solaris_echo", episode: 2))
    }

    func testUnknownFallsNil() { XCTAssertNil(parseDeepLink("player/unknown_xyz")) }

    func testDetails() { XCTAssertEqual(parseDeepLink("movie_details/neon_horizon"), .details(id: "neon_horizon")) }

    func testHome() { XCTAssertEqual(parseDeepLink("home"), .home) }

    func testTopLevelRoutes() {
        XCTAssertEqual(parseDeepLink("explore"), .explore)
        XCTAssertEqual(parseDeepLink("spatial_lounge"), .spatialLounge)
        XCTAssertEqual(parseDeepLink("my_space"), .mySpace)
    }

    func testUnknownRoutesFallNil() {
        XCTAssertNil(parseDeepLink("bogus_route"))
        XCTAssertNil(parseDeepLink("movie_details/unknown_xyz"))
        XCTAssertNil(parseDeepLink("downloads"))
        XCTAssertNil(parseDeepLink(""))
    }

    func testPlayerDefaultsEpisodeOne() {
        XCTAssertEqual(parseDeepLink("player/solaris_echo"), .player(id: "solaris_echo", episode: 1))
        XCTAssertEqual(parseDeepLink("player/solaris_echo?episode=bogus"), .player(id: "solaris_echo", episode: 1))
    }

    func testFullURLForms() {
        XCTAssertEqual(parseDeepLink("moviesapp://player/solaris_echo?episode=2"), .player(id: "solaris_echo", episode: 2))
        XCTAssertEqual(parseDeepLink("moviesapp://movie_details/neon_horizon"), .details(id: "neon_horizon"))
        XCTAssertEqual(parseDeepLink("moviesapp://nav_route?route=home"), .home)
    }

    func testRouteDeepLinkRoundTrip() {
        XCTAssertEqual(parseDeepLink(Route.player(id: "solaris_echo", episode: 2).deepLink), .player(id: "solaris_echo", episode: 2))
        XCTAssertEqual(parseDeepLink(Route.details(id: "neon_horizon").deepLink), .details(id: "neon_horizon"))
        XCTAssertEqual(parseDeepLink(Route.home.deepLink), .home)
    }
}
