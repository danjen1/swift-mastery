/// Library target (`EnumCLICore`) — no `@main` here.
/// Anything `public` can be imported by EnumCLICLI and by tests.
///
/// Replace this stub with your command enum and parser (Block B).

/// The domain model for the CLI. Prefer an enum over stringly `if`/`else` chains.
/// `Equatable` lets tests use `XCTAssertEqual`.
public enum Command: Equatable {
    case help
    // Add more cases as you implement, e.g.:
    // case version
    // case run(path: String)   // associated value — data attached to one case
}

/// Failures from parsing argv. Conforming to `Error` lets you use `throws` later
/// if you prefer that over `Result`.
public enum ParseError: Error, Equatable {
    case empty
    case unknown(String)
}

/// Parsing lives in the library so unit tests can call it without spawning a process.
public enum CommandParser {
    /// - Parameter arguments: usually `CommandLine.arguments` *without* the
    ///   program path (index 0). The CLI drops that before calling you.
    public static func parse(_ arguments: [String]) -> Result<Command, ParseError> {
        // TODO: map real flags/subcommands to Command cases.
        // Stub behavior: empty → failure; anything else → `.help` so the package builds.
        guard arguments.first != nil else {
            return .failure(.empty)
        }
        return .success(.help)
    }
}
