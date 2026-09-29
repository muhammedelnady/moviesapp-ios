import XCTest
@testable import MoviesApp

final class ViewModelTests: XCTestCase {
    @MainActor func testHeroCarousel() async {
        let vm = HomeViewModel.preview()
        XCTAssertEqual(vm.heroMovies.count, 3)
        vm.selectHero(index: 1)
        XCTAssertEqual(vm.heroIndex, 1)
    }
}
