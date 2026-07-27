import MasteryCore
import XCTest

final class MasteryCoreTests: XCTestCase {
  func testStatusMentionsPhase01() {
    let output = MasteryStatus.report()
    XCTAssertTrue(output.contains("Phase 01"))
    XCTAssertTrue(output.contains("devcheck"))
  }
}
