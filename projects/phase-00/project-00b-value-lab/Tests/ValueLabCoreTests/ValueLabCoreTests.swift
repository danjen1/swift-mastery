import ValueLabCore
import XCTest

final class ValueLabCoreTests: XCTestCase {
    func testStructCopyDoesNotShareMutation() {
        let result = ValueDemos.structCopyDemo()
        XCTAssertEqual(result.original, 1)
        XCTAssertEqual(result.copy, 2)
    }

    func testClassReferencesShareMutation() {
        let result = ValueDemos.classShareDemo()
        XCTAssertEqual(result.first, 99)
        XCTAssertEqual(result.second, 99)
    }
}
