import XCTest
@testable import MoviesApp

final class DomainModelsTests: XCTestCase {
    func testSupportedLanguageRTL() {
        XCTAssertTrue(SupportedLanguage.arabic.isRtl)
        XCTAssertEqual(SupportedLanguage.from(code: "ar"), .arabic)
        XCTAssertEqual(SupportedLanguage.from(code: "xx"), .english)
    }

    func testMovieDefaults() {
        let m = Movie(id: "x", title: "T", posterUrl: "u")
        XCTAssertEqual(m.matchPercentage, 95)
        XCTAssertEqual(m.audioSpec, "Dolby Vision • Spatial Audio • Ultra HD 4K")
    }
}
