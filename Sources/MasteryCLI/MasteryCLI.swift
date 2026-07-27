import Foundation
import MasteryCore

@main
struct MasteryCLI {
  static func main() {
    let args = Array(CommandLine.arguments.dropFirst())
    guard let command = args.first else {
      printUsage()
      Foundation.exit(2)
    }

    switch command {
    case "status":
            print(MasteryStatus.report(), terminator: "")
    case "help", "--help", "-h":
      printUsage()
    default:
      fputs("Unknown command: \(command)\n", stderr)
      printUsage()
      Foundation.exit(2)
    }
  }

  static func printUsage() {
    print(
      """
      usage: mastery <command>

      commands:
        status   Show current course focus
        help     Show this help
      """
    )
  }
}
