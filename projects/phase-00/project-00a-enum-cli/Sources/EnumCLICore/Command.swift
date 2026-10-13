/// Library target (`EnumCLICore`) — no `@main` here.
/// Anything `public` can be imported by EnumCLICLI and by tests.

/// App identity used when building `.version` (associated value is the teaching hook).
public enum AppInfo {
    public static let version = "0.1.0"
    public static let name = "enum-cli"
}

/// Domain model for the CLI. Prefer an enum over stringly `if`/`else` chains.
/// `Equatable` lets tests use `XCTAssertEqual`.
public enum Command: Equatable {
    case help
    case version(version: String)
    case run(path: String)
}

/// Failures from parsing argv.
public enum ParseError: Error, Equatable, CustomStringConvertible {
    case empty
    case unknown(String)
    case missingArgument(command: String, expected: String)

    public var description: String {
        switch self {
        case .empty:
            return "no command given (try: help)"
        case .unknown(let token):
            return "unknown command '\(token)' (try: help)"
        case .missingArgument(let command, let expected):
            return "'\(command)' needs \(expected) (example: \(command) ./path)"
        }
    }
}

/// Parsing lives in the library so unit tests can call it without spawning a process.
public enum CommandParser {
    /// - Parameter arguments: usually `CommandLine.arguments` *without* the
    ///   program path (index 0). The CLI drops that before calling you.
    public static func parse(_ arguments: [String]) -> Result<Command, ParseError> {
        guard let first = arguments.first else {
            return .failure(.empty)
        }
        switch first {
        case "help", "--help", "-h":
            return .success(.help)

        case "version", "--version", "-v":
            return .success(.version(version: AppInfo.version))

        case "run":
            guard arguments.count >= 2 else {
                return .failure(.missingArgument(command: "run", expected: "a path"))
            }
            return .success(.run(path: arguments[1]))

        default:
            return .failure(.unknown(first))
        }
    }
}

/// Pure message formatting — keeps the executable thin (print + exit only).
public enum CommandOutput {
    public static func message(for command: Command) -> String {
        switch command {
        case .help:
            return """
            \(AppInfo.name) — tiny enum-driven CLI (Phase 00)

            Usage:
              \(AppInfo.name) help
              \(AppInfo.name) version
              \(AppInfo.name) run <path>

            Flags:
              -h, --help       same as help
              -v, --version    same as version
            """

        case .version(let version):
            return "\(AppInfo.name) \(version)"

        case .run(let path):
            // No real filesystem work in this project — just echo the associated value.
            return "would run at: \(path)"
        }
    }
}
