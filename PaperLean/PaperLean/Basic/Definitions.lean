import Mathlib

/-!
# Core Definitions for *A Kernel–Lattice Criterion Equivalent to the Riemann Hypothesis*

Author of source paper: Shaimaa Said Soltan
Source: `A Kernel–Lattice Criterion Equivalent to the Riemann Hypothesis2.pdf`

This module defines the shared real/complex analytic objects used across all
section modules: even/odd parity projections, cotangent-calibrated kernels,
trigonometric cancellation functionals, the exceptional resonance set, and the
symmetry–lock deformation `Z(S, a)`.
-/

namespace PaperLean

/-- Even projection of a real function with respect to `x ↦ 1 - x`. -/
noncomputable def evenProj (f : ℝ → ℝ) (x : ℝ) : ℝ :=
  (f x + f (1 - x)) / 2

/-- Odd projection of a real function with respect to `x ↦ 1 - x`. -/
noncomputable def oddProj (f : ℝ → ℝ) (x : ℝ) : ℝ :=
  (f x - f (1 - x)) / 2

/-- Decomposition identity: `f = evenProj f + oddProj f`. -/
theorem evenProj_add_oddProj (f : ℝ → ℝ) (x : ℝ) :
    evenProj f x + oddProj f x = f x := by
  unfold evenProj oddProj
  ring

/-- The even projection is invariant under `x ↦ 1 - x`. -/
theorem evenProj_symm (f : ℝ → ℝ) (x : ℝ) :
    evenProj f (1 - x) = evenProj f x := by
  unfold evenProj
  have h : 1 - (1 - x) = x := by ring
  rw [h]
  ring

/-- The odd projection is antisymmetric under `x ↦ 1 - x`. -/
theorem oddProj_antisymm (f : ℝ → ℝ) (x : ℝ) :
    oddProj f (1 - x) = -oddProj f x := by
  unfold oddProj
  have h : 1 - (1 - x) = x := by ring
  rw [h]
  ring

/-- The kernel `K_a(x) = - cot(a x) * cot(a (1 - x)) * N_a(x)`. -/
noncomputable def cotKernel (a : ℝ) (N : ℝ → ℝ) (x : ℝ) : ℝ :=
  -(Real.cot (a * x) * Real.cot (a * (1 - x)) * N x)

/-- Trigonometric cancellation functional `C_λ(s) = ∫₀ˢ cos(λ u) du - (1/λ) sin(λ s)`. -/
noncomputable def trigCancelCos (lam s : ℝ) : ℝ :=
  (∫ u in (0 : ℝ)..s, Real.cos (lam * u)) - (1 / lam) * Real.sin (lam * s)

/-- Dual cancellation kernel `K_{cos → sin}(s) = ∫₀ˢ cos x dx - sin s`. -/
noncomputable def K_cos_to_sin (s : ℝ) : ℝ :=
  (∫ x in (0 : ℝ)..s, Real.cos x) - Real.sin s

/-- Dual cancellation kernel `K_{sin → cos}(s) = ∫₀ˢ sin x dx - (1 - cos s)`. -/
noncomputable def K_sin_to_cos (s : ℝ) : ℝ :=
  (∫ x in (0 : ℝ)..s, Real.sin x) - (1 - Real.cos s)

/-- Exceptional resonance set `E` where trigonometric factors vanish or blow up. -/
def exceptionalSet : Set ℝ :=
  { a : ℝ | a ≤ 0 ∨ ∃ k : ℤ, a = k * Real.pi ∨ a = (k + (1 / 2 : ℝ)) * Real.pi }

/-- Nonvanishing multiplier `H(s, a) = s * (sin(π (2a - 1)) + (2a - 1))` (Appendix A). -/
noncomputable def defH (s a : ℂ) : ℂ :=
  s * (Complex.sin (Real.pi * (2 * a - 1)) + (2 * a - 1))

/-- Algebraic curve `f_n(a) = a² / n - a + 1/2` (Appendix A). -/
noncomputable def defFn (a : ℂ) (n : ℕ) : ℂ :=
  a ^ 2 / (n : ℂ) - a + (1 / 2 : ℂ)

/-- Algebraic constraint `P(S, a) = S - f_n(a)` (Appendix A). -/
noncomputable def defP (S a : ℂ) (n : ℕ) : ℂ :=
  S - defFn a n

/-- Symmetry–lock deformation `Z(S, a) = H(s, a) * ζ(s) + s * P(S, a)` (Appendix A). -/
noncomputable def symLockDeform (ζ : ℂ → ℂ) (s S a : ℂ) (n : ℕ) : ℂ :=
  defH s a * ζ s + s * defP S a n

/-- Statement form of the Riemann Hypothesis for a zeta function `ζ : ℂ → ℂ`. -/
def RiemannHypothesisProp (ζ : ℂ → ℂ) : Prop :=
  ∀ ρ : ℂ, ζ ρ = 0 → 0 < ρ.re → ρ.re < 1 → ρ.re = (1 / 2 : ℝ)

end PaperLean
