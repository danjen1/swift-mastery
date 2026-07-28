import EnumCLICore  // same module name as the library *target* in Package.swift
import Foundation

/// Executable target entry point.
/// `@main` marks the type whose `static func main()` runs when you
/// `swift run enum-cli` (or run the scheme in Xcode).
/// Exactly one `@main` is allowed per executable target.
@main
struct EnumCLICLI {
    static func main() {
        // CommandLine.arguments[0] is the path to the binary itself — drop it.
        // Remaining elements are the user-facing args: ["help"], ["run", "./x"], …
        let args = Array(CommandLine.arguments.dropFirst())

        switch CommandParser.parse(args) {
        case .success(let command):
            // TODO: handle each Command case (print help text, version, etc.)
            print("stub: \(command)")
        case .failure(let error):
            // Write errors to stderr so stdout stays clean for real output later.
            fputs("error: \(error)\n", stderr)
            // Exit codes: 0 success; non-zero failure. 2 often means bad usage.
            Foundation.exit(2)
        }
    }
}
