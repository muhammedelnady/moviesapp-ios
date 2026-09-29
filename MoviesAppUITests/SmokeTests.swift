import XCTest

// Task 8 smoke tests: tab navigation (Home <-> Explore), the
// tab -> details -> player flow, and an Arabic RTL launch check.
//
// NOTE: the app uses a custom liquid-glass dock (LiquidBottomDock), not a
// UITabBar, so tabs are `app.buttons["nav_*"]` (accessibilityIdentifiers
// ported 1:1 from the Android testTags) rather than `tabBars.buttons`.

final class SmokeTests: XCTestCase {
    private var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }

    func testTabsNavigateHomeAndExplore() {
        XCTAssertTrue(app.buttons["nav_home"].waitForExistence(timeout: 15))
        XCTAssertTrue(screen("home_screen").waitForExistence(timeout: 5))

        app.buttons["nav_explore"].tap()
        XCTAssertTrue(screen("explore_screen").waitForExistence(timeout: 5))

        app.buttons["nav_home"].tap()
        XCTAssertTrue(screen("home_screen").waitForExistence(timeout: 5))
    }

    func testDetailsToPlayerFlow() {
        XCTAssertTrue(app.buttons["nav_home"].waitForExistence(timeout: 15))
        XCTAssertTrue(screen("home_screen").waitForExistence(timeout: 15))
        
        let heroDetails = app.descendants(matching: .any)["btn_hero_details"]
        XCTAssertTrue(heroDetails.waitForExistence(timeout: 15))
        heroDetails.tap()

        XCTAssertTrue(screen("movie_details_screen").waitForExistence(timeout: 15))
        let playPrimary = app.descendants(matching: .any)["btn_details_play_primary"]
        XCTAssertTrue(playPrimary.waitForExistence(timeout: 15))
        playPrimary.tap()

        XCTAssertTrue(screen("player_screen").waitForExistence(timeout: 15))
    }

    /// Arabic launch: the ar localization (Localizable.xcstrings) must exist
    /// and Home must still render mirrored via native RTL layout.
    func testArabicRTLShowsHome() {
        let arabicApp = XCUIApplication()
        arabicApp.launchArguments += ["-AppleLanguages", "(ar)"]
        arabicApp.launch()

        XCTAssertTrue(arabicApp.buttons["nav_home"].waitForExistence(timeout: 15))
        XCTAssertTrue(
            arabicApp.descendants(matching: .any)["home_screen"].waitForExistence(timeout: 5)
        )
    }

    // MARK: - Helpers

    /// Screen roots carry accessibilityIdentifiers on different view types
    /// (ScrollView vs ZStack), so match any element type by identifier.
    private func screen(_ identifier: String) -> XCUIElement {
        app.descendants(matching: .any)[identifier]
    }
}
