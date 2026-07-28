public enum MasteryStatus {
  public static let currentPhase = "Phase 00 — Language Refresh"
  public static let nextStep =
    "phase-00/reading-plan.md (Block A); SPM walkthrough in projects/phase-00/project-00a-enum-cli"

  public static func report() -> String {
    """
    Swift Mastery
    Current focus: \(currentPhase)
    Next: \(nextStep)
    Progress: PROGRESS.md

    """
  }
}
