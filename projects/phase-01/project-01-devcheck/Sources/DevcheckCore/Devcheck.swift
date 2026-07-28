import Foundation

public struct CheckResult: Equatable, Sendable {
  public var id: String
  public var passed: Bool
  public var detail: String
  public var verboseDetail: String?

  public init(
    id: String,
    passed: Bool,
    detail: String,
    verboseDetail: String? = nil
  ) {
    self.id = id
    self.passed = passed
    self.detail = detail
    self.verboseDetail = verboseDetail
  }

  public func line(verbose: Bool) -> String {
    let status = passed ? "PASS" : "FAIL"
    var text = "[\(status)] \(id): \(detail)"
    if verbose, let verboseDetail, !verboseDetail.isEmpty {
      text += " (\(verboseDetail))"
    }
    return text
  }
}

public protocol EnvironmentProbing: Sendable {
  func swiftVersionText() -> String?
  func executableExists(_ name: String) -> Bool
  func isGitWorkTree(startingAt directory: URL) -> Bool
  func findCoursePackageSwift(startingAt directory: URL) -> URL?
}

public struct ProcessEnvironmentProbe: EnvironmentProbing {
  public init() {}

  public func swiftVersionText() -> String? {
    let output = run("/usr/bin/env", arguments: ["swift", "--version"])
    return output?.trimmingCharacters(in: .whitespacesAndNewlines)
  }

  public func executableExists(_ name: String) -> Bool {
    run("/usr/bin/env", arguments: ["which", name]) != nil
  }

  public func isGitWorkTree(startingAt directory: URL) -> Bool {
    let output = run(
      "/usr/bin/env",
      arguments: ["git", "-C", directory.path, "rev-parse", "--is-inside-work-tree"]
    )?
    .trimmingCharacters(in: .whitespacesAndNewlines)
    return output == "true"
  }

  public func findCoursePackageSwift(startingAt directory: URL) -> URL? {
    var current = directory.standardizedFileURL
    let fileManager = FileManager.default
    while true {
      let candidate = current.appendingPathComponent("Package.swift")
      if fileManager.fileExists(atPath: candidate.path),
        let contents = try? String(contentsOf: candidate, encoding: .utf8),
        contents.contains("name: \"swift-mastery\"")
      {
        return candidate
      }
      let parent = current.deletingLastPathComponent()
      if parent.path == current.path {
        return nil
      }
      current = parent
    }
  }

  private func run(_ launchPath: String, arguments: [String]) -> String? {
    let process = Process()
    let pipe = Pipe()
    process.executableURL = URL(fileURLWithPath: launchPath)
    process.arguments = arguments
    process.standardOutput = pipe
    process.standardError = Pipe()
    do {
      try process.run()
      process.waitUntilExit()
    } catch {
      return nil
    }
    guard process.terminationStatus == 0 else {
      return nil
    }
    let data = pipe.fileHandleForReading.readDataToEndOfFile()
    let text = String(decoding: data, as: UTF8.self)
    return text.isEmpty ? nil : text
  }
}

public struct Devcheck {
  private let probe: any EnvironmentProbing
  private let startingDirectory: URL

  public init(
    probe: any EnvironmentProbing = ProcessEnvironmentProbe(),
    startingDirectory: URL = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
  ) {
    self.probe = probe
    self.startingDirectory = startingDirectory
  }

  public func run() -> [CheckResult] {
    [
      checkSwift(),
      checkExecutable(named: "git"),
      // Still open: Xcode, git work tree, course Package.swift
      // checkXcode(),
      // checkGitWorkTree(),
      // checkCoursePackage(),
    ]
  }

  public func checkSwift() -> CheckResult {
    guard let versionText = probe.swiftVersionText(), !versionText.isEmpty else {
      return CheckResult(
        id: "swift",
        passed: false,
        detail: "swift --version failed"
      )
    }
    let firstLine =
      versionText.split(separator: "\n", maxSplits: 1).first
      .map(String.init) ?? versionText
    return CheckResult(
      id: "swift",
      passed: true,
      detail: firstLine,
      verboseDetail: versionText
    )
  }

  public func checkExecutable(named name: String) -> CheckResult {
    let passed = probe.executableExists(name)
    return CheckResult(
      id: "executable:\(name)",
      passed: passed,
      detail: passed ? "found" : "missing from PATH"
    )
  }

  public func checkGitWorkTree() -> CheckResult {
    let passed = probe.isGitWorkTree(startingAt: startingDirectory)
    return CheckResult(
      id: "git-work-tree",
      passed: passed,
      detail: passed ? "inside a git work tree" : "not a git work tree"
    )
  }

  public func checkCoursePackage() -> CheckResult {
    if let url = probe.findCoursePackageSwift(startingAt: startingDirectory) {
      return CheckResult(
        id: "course-package",
        passed: true,
        detail: "found Package.swift",
        verboseDetail: url.path
      )
    }
    return CheckResult(
      id: "course-package",
      passed: false,
      detail: "course Package.swift (name: \"swift-mastery\") not found"
    )
  }
}
