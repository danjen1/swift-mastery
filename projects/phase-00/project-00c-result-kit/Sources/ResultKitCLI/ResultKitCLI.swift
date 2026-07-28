import Foundation
import ResultKitCore

@main
struct ResultKitCLI {
    static func main() {
        let input = CommandLine.arguments.dropFirst().first ?? ""
        do {
            try NonEmptyValidator().validate(input)
            print("ok: \(input)")
        } catch {
            fputs("error: \(error)\n", stderr)
            Foundation.exit(1)
        }
    }
}
