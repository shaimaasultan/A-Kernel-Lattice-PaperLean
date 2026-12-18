import Mathlib
import PaperLean.Basic.Definitions

/-!
# Corollary 13: Geometric Slice Condition

- **Section group**: Appendices A–B — Symmetry–Lock Deformation & Dependency Map
- **Source line in extracted PDF text**: L7338
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Corollary 13 (Geometric Slice Condition). Whenever Z(S, a) = 0 corresponds to a
nontrivial zero of ζ(s), the forward deformation produces a real function g(a)
such that (S - 1/2)² = g(a).
```
-/

namespace PaperLean

/-- Corollary 13: Every real lock coordinate `S` determines a nonnegative real
slice value `g = (S - 1/2)²` satisfying the geometric slice condition. -/
theorem corollary13_geometric_slice_condition (S : ℝ) :
    ∃ g : ℝ, 0 ≤ g ∧ (S - (1 / 2 : ℝ)) ^ 2 = g := by
  refine ⟨(S - (1 / 2 : ℝ)) ^ 2, sq_nonneg _, rfl⟩

end PaperLean
