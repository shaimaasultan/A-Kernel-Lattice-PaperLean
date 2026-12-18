import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 36: Geometric Slice Condition

- **Section group**: Appendices A–B — Symmetry–Lock Deformation & Dependency Map
- **Source line in extracted PDF text**: L7347
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 36 (Geometric Slice Condition). Let a ∈ (0, 1) and suppose (S - 1/2)² = g(a)
with g(a) ≥ 0. Then S = 1/2 ± √g(a).
```
-/

namespace PaperLean

/-- Lemma 36: Exact real solution set of the quadratic slice equation `(S - 1/2)² = g`
for `0 ≤ g`. -/
theorem lemma36_geometric_slice_condition (S g : ℝ) (hg : 0 ≤ g) :
    (S - (1 / 2 : ℝ)) ^ 2 = g ↔
      S = (1 / 2 : ℝ) + Real.sqrt g ∨ S = (1 / 2 : ℝ) - Real.sqrt g := by
  have hsq : g = (Real.sqrt g) ^ 2 := (Real.sq_sqrt hg).symm
  constructor
  · intro h
    have h' : (S - (1 / 2 : ℝ)) ^ 2 = (Real.sqrt g) ^ 2 := by linarith
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp h' with hpos | hneg
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl)
    · ring_nf; rw [Real.sq_sqrt hg]
    · ring_nf; rw [Real.sq_sqrt hg]

end PaperLean
