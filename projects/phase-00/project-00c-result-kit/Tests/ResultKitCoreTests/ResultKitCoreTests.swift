import ResultKitCore
import XCTest

final class ResultKitCoreTests: XCTestCase {
    func testNonEmptyRejectsEmpty() {
        XCTAssertThrowsError(try NonEmptyValidator().validate("")) { error in
            XCTAssertEqual(error as? ValidationError, .empty)
        }
    }

    func testNonEmptyAcceptsText() throws {
        try NonEmptyValidator().validate("hi")
    }
}
