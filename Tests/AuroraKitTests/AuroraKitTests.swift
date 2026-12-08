
import XCTest
@testable import AuroraKit

final class AuroraKitTests: XCTestCase {

    func testVersion() {
        XCTAssertEqual(AuroraKit.version, "1.0.0")
    }

    func testMidnightThemeExists() {
        let theme = AuroraTheme.midnight
        XCTAssertNotNil(theme.background)
        XCTAssertNotNil(theme.primary)
        XCTAssertNotNil(theme.accent)
    }

    func testOceanThemeExists() {
        let theme = AuroraTheme.ocean
        XCTAssertNotNil(theme.background)
        XCTAssertNotNil(theme.secondary)
    }

    func testLightThemeExists() {
        let theme = AuroraTheme.light
        XCTAssertNotNil(theme.background)
    }
}
