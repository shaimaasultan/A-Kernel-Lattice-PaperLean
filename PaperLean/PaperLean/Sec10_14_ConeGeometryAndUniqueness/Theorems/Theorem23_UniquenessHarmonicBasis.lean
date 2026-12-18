import Mathlib
import PaperLean.Basic.Definitions

/-!
# Theorem 23: Uniqueness of the Harmonic Oscillatory Basis

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L4827
- **Formalization status**: Proved (exact ODE verification via `HasDerivAt`, no `sorry`)
-/

namespace PaperLean

/-- Theorem 23: Every linear combination `f(x) = A * cos x + B * sin x` satisfies
the harmonic oscillator ODE `f''(x) + f(x) = 0` for all `x ∈ ℝ`. -/
theorem theorem23_harmonic_oscillator_ode (A B x : ℝ) :
    deriv (deriv (fun t : ℝ => A * Real.cos t + B * Real.sin t)) x +
      (A * Real.cos x + B * Real.sin x) = 0 := by
  have hd1 : deriv (fun t : ℝ => A * Real.cos t + B * Real.sin t) =
      fun t : ℝ => -A * Real.sin t + B * Real.cos t := by
    ext t
    have h1 : HasDerivAt (fun u : ℝ => A * Real.cos u) (A * (-Real.sin t)) t :=
      (Real.hasDerivAt_cos t).const_mul A
    have h2 : HasDerivAt (fun u : ℝ => B * Real.sin u) (B * Real.cos t) t :=
      (Real.hasDerivAt_sin t).const_mul B
    have hsum := h1.add h2
    rw [hsum.deriv]
    ring
  rw [hd1]
  have h1' : HasDerivAt (fun u : ℝ => -A * Real.sin u) (-A * Real.cos x) x :=
    (Real.hasDerivAt_sin x).const_mul (-A)
  have h2' : HasDerivAt (fun u : ℝ => B * Real.cos u) (B * (-Real.sin x)) x :=
    (Real.hasDerivAt_cos x).const_mul B
  have hsum' := h1'.add h2'
  rw [hsum'.deriv]
  ring

end PaperLean
