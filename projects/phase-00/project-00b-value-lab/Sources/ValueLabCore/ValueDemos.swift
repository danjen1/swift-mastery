/// Replace stubs with real demos (Block C).
public struct Counter {
    public var value: Int
    public init(value: Int = 0) { self.value = value }

    public mutating func bump() {
        value += 1
    }
}

public final class RefCounter {
    public var value: Int
    public init(value: Int = 0) { self.value = value }
}

public enum ValueDemos {
    /// Returns the original and the copy's values after bumping only the copy.
    public static func structCopyDemo() -> (original: Int, copy: Int) {
        var original = Counter(value: 1)
        var copy = original
        copy.bump()
        // TODO: confirm you understand why these differ; adjust if you change the API
        return (original.value, copy.value)
    }

    public static func classShareDemo() -> (first: Int, second: Int) {
        let first = RefCounter(value: 1)
        let second = first
        second.value = 99
        return (first.value, second.value)
    }
}
