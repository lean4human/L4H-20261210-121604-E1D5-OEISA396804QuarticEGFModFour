-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Residue.QuarticEGFModFour

open PowerSeries
open D5.S1.Recurrence.Residue.QuarticEGFFixedPoint

theorem wishpool_solution : wishpool_target_prop := by
  constructor
  · exact unique_solution
  · intro f hf n hn
    have hf' : constantCoeff f = 0 ∧
        f = X * (exp ℚ).subst (iterateComp f 4) := hf
    have hfa : f = A := fixed_unique hf'.1 A_equation.1 hf'.2 A_equation.2
    subst f
    exact ⟨a n, integral_coefficients n,
      D5.S1.Recurrence.Residue.QuarticEGFModFour.mod_four n hn⟩
