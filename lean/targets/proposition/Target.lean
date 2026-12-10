import Mathlib

open PowerSeries

/-- The defining equation uses composition, with the zeroth iterate given by X. -/
def A396804.IsSeries (f : PowerSeries ℚ) : Prop :=
  constantCoeff f = 0 ∧
    f = X * (exp ℚ).subst (f.subst (f.subst (f.subst (f.subst X))))

/-- Existence and uniqueness of the series and the EGF congruence in every positive degree. -/
def wishpool_target_prop : Prop :=
  (∃! f : PowerSeries ℚ, A396804.IsSeries f) ∧
    ∀ f : PowerSeries ℚ, A396804.IsSeries f →
      ∀ n : ℕ, 1 ≤ n →
        ∃ m : ℕ, (m : ℚ) = (n.factorial : ℚ) * coeff n f ∧ Nat.ModEq 4 m n
