import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec07_09_ParityAndRHContradiction.Propositions.Prop02_ParityConstraint

/-!
# Proposition 3: No Off–Line Zeros

- **Section group**: Sections 7–9 — Parity Separation, RH Contradiction & Main Equivalence
- **Source line in extracted PDF text**: L3211
- **Formalization status**: Proved (conditional contradiction core, no `sorry`)

## Paper Statement
```text
Proposition 3 (No Off–Line Zeros). If the kernel–lattice identity holds and
every off-line zero produces a nonzero odd lattice oscillation, then every
nontrivial zero ρ satisfies Re(ρ) = 1/2.
```
-/

namespace PaperLean

/-- Proposition 3: Under lattice vanishing of `oddProj Z` and the off-line
oscillation criterion, every nontrivial zero lies on `Re(ρ) = 1/2`. -/
theorem prop03_no_offline_zeros
    (ζ : ℂ → ℂ) (Z : ℝ → ℝ) (a : ℝ)
    (hvanish : ∀ n : ℤ, oddProj Z ((n : ℝ) / a) = 0)
    (hoffline : ∀ ρ : ℂ, ζ ρ = 0 → 0 < ρ.re → ρ.re < 1 →
      ρ.re ≠ (1 / 2 : ℝ) → ∃ n : ℤ, oddProj Z ((n : ℝ) / a) ≠ 0) :
    RiemannHypothesisProp ζ := by
  intro ρ hζ hlo hhi
  by_contra hne
  exact prop02_parity_constraint ζ Z a hvanish hoffline ρ hζ hlo hhi hne

end PaperLean
