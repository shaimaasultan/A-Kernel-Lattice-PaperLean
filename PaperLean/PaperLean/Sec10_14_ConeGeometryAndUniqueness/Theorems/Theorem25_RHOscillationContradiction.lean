import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec07_09_ParityAndRHContradiction.Propositions.Prop03_NoOffLineZeros

/-!
# Theorem 25: RH via Oscillation Contradiction on a General Lattice

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L4987
- **Formalization status**: Proved (conditional contradiction core, no `sorry`)
-/

namespace PaperLean

/-- Theorem 25: Under lattice vanishing of `oddProj Z` on the `a`-lattice and the
off-line oscillation criterion, every nontrivial zero satisfies `Re(ρ) = 1/2`. -/
theorem theorem25_rh_oscillation_contradiction
    (ζ : ℂ → ℂ) (Z : ℝ → ℝ) (a : ℝ)
    (hvanish : ∀ n : ℤ, oddProj Z ((n : ℝ) / a) = 0)
    (hoffline : ∀ ρ : ℂ, ζ ρ = 0 → 0 < ρ.re → ρ.re < 1 →
      ρ.re ≠ (1 / 2 : ℝ) → ∃ n : ℤ, oddProj Z ((n : ℝ) / a) ≠ 0) :
    RiemannHypothesisProp ζ :=
  prop03_no_offline_zeros ζ Z a hvanish hoffline

end PaperLean
