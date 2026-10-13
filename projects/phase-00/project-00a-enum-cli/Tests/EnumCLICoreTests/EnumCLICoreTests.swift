import EnumCLICore
import XCTest

/// Test target: runs with `swift test` (or ⌘U in Xcode on this package).
/// We test the *library*, not by launching the `enum-cli` process.
final class EnumCLICoreTests: XCTestCase {
    func testParseHelp() {
        XCTAssertEqual(CommandParser.parse(["help"]), .success(.help))
        XCTAssertEqual(CommandParser.parse(["--help"]), .success(.help))
        XCTAssertEqual(CommandParser.parse(["-h"]), .success(.help))
    }

    func testParseVersion() {
        let expected = Command.version(version: AppInfo.version)
        XCTAssertEqual(CommandParser.parse(["version"]), .success(expected))
        XCTAssertEqual(CommandParser.parse(["--version"]), .success(expected))
        XCTAssertEqual(CommandParser.parse(["-v"]), .success(expected))
    }

    func testParseRun() {
        XCTAssertEqual(
            CommandParser.parse(["run", "./scripts/build.sh"]),
            .success(.run(path: "./scripts/build.sh"))
        )
    }

    func testParseRunMissingPath() {
        XCTAssertEqual(
            CommandParser.parse(["run"]),
            .failure(.missingArgument(command: "run", expected: "a path"))
        )
    }

    func testParseEmpty() {
        XCTAssertEqual(CommandParser.parse([]), .failure(.empty))
    }

    func testParseUnknown() {
        XCTAssertEqual(CommandParser.parse(["deploy"]), .failure(.unknown("deploy")))
    }

    func testOutputMessages() {
        XCTAssertTrue(CommandOutput.message(for: .help).contains("Usage:"))
        XCTAssertEqual(
            CommandOutput.message(for: .version(version: "0.1.0")),
            "enum-cli 0.1.0"
        )
        XCTAssertEqual(
            CommandOutput.message(for: .run(path: "./x")),
            "would run at: ./x"
        )
    }
}
