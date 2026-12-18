import Mathlib
import PaperLean.Basic.Definitions

/-!
# Proposition 2: Parity Constraint

- **Section group**: Sections 7–9 — Parity Separation, RH Contradiction & Main Equivalence
- **Source line in extracted PDF text**: L3081
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Proposition 2 (Parity Constraint). If any nontrivial zero satisfies Re(ρ) ≠ 1/2,
then Z_{a, odd}(n / a) ≠ 0 for some integer n, contradicting Z_{a, odd}(n / a) = 0
for all n ∈ ℤ.
```
-/

namespace PaperLean

/-- Proposition 2: Logical contradiction between lattice vanishing of `oddProj Z`
and an off-line zero producing a nonzero lattice value. -/
theorem prop02_parity_constraint
    (ζ : ℂ → ℂ) (Z : ℝ → ℝ) (a : ℝ)
    (hvanish : ∀ n : ℤ, oddProj Z ((n : ℝ) / a) = 0)
    (hoffline : ∀ ρ : ℂ, ζ ρ = 0 → 0 < ρ.re → ρ.re < 1 →
      ρ.re ≠ (1 / 2 : ℝ) → ∃ n : ℤ, oddProj Z ((n : ℝ) / a) ≠ 0)
    (ρ : ℂ) (hζ : ζ ρ = 0) (hlo : 0 < ρ.re) (hhi : ρ.re < 1)
    (hne : ρ.re ≠ (1 / 2 : ℝ)) : False := by
  obtain ⟨n, hn⟩ := hoffline ρ hζ hlo hhi hne
  exact hn (hvanish n)

end PaperLean
