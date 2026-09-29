import XCTest

final class HomeScreenUITests: XCTestCase {

    private var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }

    func testHomeScreenIsDisplayed() throws {
        XCTAssertTrue(app.buttons["nav_home"].waitForExistence(timeout: 15))
        XCTAssertTrue(screen("home_screen").waitForExistence(timeout: 15))
        XCTAssertTrue(app.descendants(matching: .any)["btn_hero_play"].waitForExistence(timeout: 15))
        XCTAssertTrue(app.descendants(matching: .any)["btn_hero_details"].waitForExistence(timeout: 15))
    }

    func testEndToEndNavigationAcrossTabs() throws {
        XCTAssertTrue(app.buttons["nav_home"].waitForExistence(timeout: 15))

        // Navigate to Explore
        app.buttons["nav_explore"].tap()
        XCTAssertTrue(screen("explore_screen").waitForExistence(timeout: 15))

        // Navigate to My Space
        app.buttons["nav_myspace"].tap()
        XCTAssertTrue(screen("myspace_screen").waitForExistence(timeout: 15))

        // Return to Home
        app.buttons["nav_home"].tap()
        XCTAssertTrue(screen("home_screen").waitForExistence(timeout: 15))
    }

    func testEndToEndMoviePlaybackFlow() throws {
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

    private func screen(_ identifier: String) -> XCUIElement {
        app.descendants(matching: .any)[identifier]
    }
}
