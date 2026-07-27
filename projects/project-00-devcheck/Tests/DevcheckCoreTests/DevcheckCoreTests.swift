import DevcheckCore
import Foundation
import XCTest

final class DevcheckCoreTests: XCTestCase {
  func testSwiftCheckPassesWithProbe() {
    let probe = FakeProbe(swiftVersion: "Apple Swift version 6.4\nTarget: arm64")
    let result = Devcheck(probe: probe).checkSwift()
    XCTAssertTrue(result.passed)
    XCTAssertEqual(result.id, "swift")
    XCTAssertTrue(result.detail.contains("Swift version 6.4"))
  }

  func testSwiftCheckFailsWhenMissing() {
    let probe = FakeProbe(swiftVersion: nil)
    let result = Devcheck(probe: probe).checkSwift()
    XCTAssertFalse(result.passed)
  }

  func testGitExecutableCheck() {
    let probe = FakeProbe(executables: ["git"])
    XCTAssertTrue(Devcheck(probe: probe).checkExecutable(named: "git").passed)
    XCTAssertFalse(Devcheck(probe: probe).checkExecutable(named: "uv").passed)
  }

  func testLineFormat() {
    let result = CheckResult(id: "swift", passed: true, detail: "ok", verboseDetail: "full")
    XCTAssertEqual(result.line(verbose: false), "[PASS] swift: ok")
    XCTAssertEqual(result.line(verbose: true), "[PASS] swift: ok (full)")
  }
}

private struct FakeProbe: EnvironmentProbing {
  var swiftVersion: String?
  var executables: Set<String> = []
  var gitWorkTree = false
  var coursePackage: URL?

  func swiftVersionText() -> String? { swiftVersion }

  func executableExists(_ name: String) -> Bool {
    executables.contains(name)
  }

  func isGitWorkTree(startingAt directory: URL) -> Bool {
    _ = directory
    return gitWorkTree
  }

  func findCoursePackageSwift(startingAt directory: URL) -> URL? {
    _ = directory
    return coursePackage
  }
}
