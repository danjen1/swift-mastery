public enum MasteryStatus {
  public static let currentPhase = "Phase 00 — Language Refresh"
  public static let nextStep =
    "phase-00/scratch (swift run block-a) + reading-plan Block A; then quiz-a"

  public static func report() -> String {
    """
    Swift Mastery
    Current focus: \(currentPhase)
    Next: \(nextStep)
    Progress: PROGRESS.md

    """
  }
}
