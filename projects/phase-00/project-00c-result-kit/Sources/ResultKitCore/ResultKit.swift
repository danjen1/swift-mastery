/// Replace stubs with a real protocol + errors (Block D).
public enum ValidationError: Error, Equatable, Sendable {
    case empty
    case tooShort(minimum: Int)
}

public protocol Validating: Sendable {
    func validate(_ input: String) throws
}

public struct NonEmptyValidator: Validating {
    public init() {}

    public func validate(_ input: String) throws {
        // TODO: throw ValidationError.empty when appropriate
        if input.isEmpty {
            throw ValidationError.empty
        }
    }
}

public enum ResultKit {
    public static func firstValid(
        _ inputs: [String],
        using validator: some Validating
    ) throws -> String {
        // TODO: return the first input that validates; throw if none
        guard let first = inputs.first else {
            throw ValidationError.empty
        }
        try validator.validate(first)
        return first
    }
}
