import EnumCLICore
import XCTest

/// Test target: runs with `swift test` (or ⌘U in Xcode on this package).
/// We test the *library*, not by launching the `enum-cli` process.
final class EnumCLICoreTests: XCTestCase {
    func testParseHelpStub() {
        // Replace with real cases as you implement (version, run(path:), unknowns…).
        let result = CommandParser.parse(["help"])
        XCTAssertEqual(result, .success(.help))
    }
}
