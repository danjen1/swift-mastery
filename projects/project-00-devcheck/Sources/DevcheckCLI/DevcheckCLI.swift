import DevcheckCore
import Foundation

@main
struct DevcheckCLI {
  static func main() {
    let args = Array(CommandLine.arguments.dropFirst())
    var verbose = false

    for arg in args {
      switch arg {
      case "--verbose", "-v":
        verbose = true
      case "--help", "-h":
        printHelp()
        return
      default:
        fputs("Unknown option: \(arg)\n", stderr)
        printHelp()
        Foundation.exit(2)
      }
    }

    let results = Devcheck().run()
    for result in results {
      print(result.line(verbose: verbose))
    }

    Foundation.exit(results.allSatisfy(\.passed) ? 0 : 1)
  }

  static func printHelp() {
    print(
      """
      usage: devcheck [--verbose]

      Check whether this machine is ready for the Swift Mastery course.
      Prints one labeled pass/fail line per check; exits 0 only when all
      required checks pass.
      """
    )
  }
}
