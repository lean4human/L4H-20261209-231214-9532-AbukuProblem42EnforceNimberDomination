import Mathlib.Order.Lattice.Nat
import Mathlib.Data.Set.Lattice

/- Abuku et al., arXiv:2311.01006v2, Problem 42. -/

/-- Every starting position has a uniform bound on the length of play. -/
def abukuShort {X : Type} (f : X → Set X) : Prop :=
  ∀ x : X, ∃ T : ℕ, ∀ s : ℕ → X, s 0 = x → ∃ i ≤ T, s (i + 1) ∉ f (s i)

def abukuJointlyShort {X : Type} (fA fB : X → Set X) : Prop :=
  abukuShort fun x => fA x ∪ fB x

/-- P marks the positions won by the previous player. -/
def abukuIsOutcome {X : Type} (f : X → Set X) (P : X → Prop) : Prop :=
  ∀ x, P x ↔ ∀ y ∈ f x, ¬ P y

/-- The opponent can enforce either option map before each move. -/
def abukuIsEnforceOutcome {X : Type} (fA fB : X → Set X) (P : X → Prop) : Prop :=
  ∀ x, P x ↔ ((∀ y ∈ fA x, ¬ P y) ∨ (∀ y ∈ fB x, ¬ P y))

noncomputable def abukuMex (s : Set ℕ) : ℕ :=
  sInf sᶜ

def abukuIsNimValue {X : Type} (f : X → Set X) (G : X → ℕ) : Prop :=
  ∀ x, G x = abukuMex (G '' f x)

def abukuIsEnforceNimValue {X : Type} (fA fB : X → Set X) (G : X → ℕ) : Prop :=
  ∀ x, G x = abukuMex (G '' fA x ∩ G '' fB x)

/-- Does ruleset domination imply equality of the ordinary and enforce nimbers? -/
def wishpool_target_prop : Prop :=
  ∀ (X : Type) (fA fB : X → Set X), abukuJointlyShort fA fB →
    ∀ (PA PE : X → Prop) (GA GE : X → ℕ),
      abukuIsOutcome fA PA → abukuIsEnforceOutcome fA fB PE →
      abukuIsNimValue fA GA → abukuIsEnforceNimValue fA fB GE →
      (∀ x, PE x ↔ PA x) → ∀ x, GE x = GA x
