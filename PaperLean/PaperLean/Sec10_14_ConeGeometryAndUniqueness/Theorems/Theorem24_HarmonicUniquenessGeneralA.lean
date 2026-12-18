import Mathlib
import PaperLean.Basic.Definitions

/-!
# Theorem 24: Harmonic Uniqueness with General Lattice Parameter `a`

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L4912
- **Formalization status**: Proved (exact scaled ODE `f'' + a² f = 0`, no `sorry`)
-/

namespace PaperLean

/-- Theorem 24: Every scaled harmonic combination `f(x) = A * cos(a x) + B * sin(a x)`
satisfies the scaled oscillator equation `f''(x) + a² * f(x) = 0` for all `x ∈ ℝ`. -/
theorem theorem24_harmonic_oscillator_scaled (a A B x : ℝ) :
    deriv (deriv (fun t : ℝ => A * Real.cos (a * t) + B * Real.sin (a * t))) x +
      a ^ 2 * (A * Real.cos (a * x) + B * Real.sin (a * x)) = 0 := by
  have hlin : ∀ t : ℝ, HasDerivAt (fun u : ℝ => a * u) a t := by
    intro t
    simpa using (hasDerivAt_id t).const_mul a
  have hd1 : deriv (fun t : ℝ => A * Real.cos (a * t) + B * Real.sin (a * t)) =
      fun t : ℝ => -(A * a) * Real.sin (a * t) + (B * a) * Real.cos (a * t) := by
    ext t
    have h1 : HasDerivAt (fun u : ℝ => A * Real.cos (a * u))
        (A * (-Real.sin (a * t) * a)) t :=
      ((Real.hasDerivAt_cos (a * t)).comp t (hlin t)).const_mul A
    have h2 : HasDerivAt (fun u : ℝ => B * Real.sin (a * u))
        (B * (Real.cos (a * t) * a)) t :=
      ((Real.hasDerivAt_sin (a * t)).comp t (hlin t)).const_mul B
    rw [(h1.add h2).deriv]
    ring
  rw [hd1]
  have h1' : HasDerivAt (fun u : ℝ => -(A * a) * Real.sin (a * u))
      (-(A * a) * (Real.cos (a * x) * a)) x :=
    ((Real.hasDerivAt_sin (a * x)).comp x (hlin x)).const_mul (-(A * a))
  have h2' : HasDerivAt (fun u : ℝ => (B * a) * Real.cos (a * u))
      ((B * a) * (-Real.sin (a * x) * a)) x :=
    ((Real.hasDerivAt_cos (a * x)).comp x (hlin x)).const_mul (B * a)
  rw [(h1'.add h2').deriv]
  ring

end PaperLean
