-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S0.Certificates.Games.AbukuEnforceNimberDomination

open D5.S0.Certificates.Games.AbukuEnforceNimberDomination

private theorem abukuOutcomeN_iff_not_P (outcome : Outcome) :
    outcome = Outcome.N ↔ ¬ (outcome = Outcome.P) := by
  cases outcome <;> simp

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro hTarget
  unfold wishpool_target_prop at hTarget
  refine D5.S0.Certificates.Games.AbukuEnforceNimberDomination.result ?_
  intro X fA fB hJointlyShort OA OE GA GE hOA hOE hGA hGE hDomination
  refine hTarget X fA fB hJointlyShort (fun x => OA x = Outcome.P)
    (fun x => OE x = Outcome.P) GA GE ?_ ?_ hGA hGE ?_
  · intro x
    simpa only [abukuOutcomeN_iff_not_P] using hOA x
  · intro x
    simpa only [abukuOutcomeN_iff_not_P] using hOE x
  · intro x
    change (OE x = Outcome.P) ↔ (OA x = Outcome.P)
    rw [hDomination x]
