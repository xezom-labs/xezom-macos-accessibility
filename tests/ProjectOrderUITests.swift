import XCTest

/// Add to an existing macOS UI test target. Launch an isolated English fixture
/// with Aurora first and Borealis selected second, and a window undo manager.
final class ProjectOrderUITests: XCTestCase {
    @MainActor
    func testMoveAndUndo() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launchArguments += ["-AppleLanguages", "(en)", "-projectOrderFixture"]
        app.launch()
        let position = app.staticTexts["projects.position"]
        let up = app.buttons["projects.up"]
        func expectPosition(_ text: String) {
            let matches = NSPredicate(format: "label == %@ OR value == %@", text, text)
            let updated = XCTNSPredicateExpectation(predicate: matches, object: position)
            XCTAssertEqual(XCTWaiter.wait(for: [updated], timeout: 5), .completed)
        }
        expectPosition("Borealis, position 2 of 2")
        XCTAssertTrue(up.isEnabled)
        up.click()
        expectPosition("Borealis, position 1 of 2")
        XCTAssertFalse(up.isEnabled)
        app.typeKey("z", modifierFlags: .command)
        expectPosition("Borealis, position 2 of 2")
        XCTAssertTrue(up.isEnabled)
    }
}
