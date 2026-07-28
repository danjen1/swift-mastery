import MasteryCore
import XCTest

final class MasteryCoreTests: XCTestCase {
  func testStatusMentionsPhase00() {
    let output = MasteryStatus.report()
    XCTAssertTrue(output.contains("Phase 00"))
    XCTAssertTrue(output.contains("reading-plan"))
  }
}
