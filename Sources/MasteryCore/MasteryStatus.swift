public enum MasteryStatus {
  public static let currentPhase = "Phase 01 — Foundations & Tooling"
  public static let nextStep = "projects/project-00-devcheck + ownership lab"

  public static func report() -> String {
    """
    Swift Mastery
    Current focus: \(currentPhase)
    Next: \(nextStep)
    Progress: PROGRESS.md

    """
  }
}
