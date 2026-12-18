import Mathlib
import PaperLean.Basic.Definitions

/-!
# Corollary 11: Harmonic Uniqueness in the RH Structural Framework

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L4862
- **Formalization status**: Proved (harmonic parity decomposition core, no `sorry`)
-/

namespace PaperLean

/-- Corollary 11: In the decomposition `A = Z + η` with even `Z`, the odd part
of `A` equals the odd part of `η`, which vanishes iff `η` is invariant under
reflection `x ↦ 1 - x`. -/
theorem corollary11_harmonic_uniqueness_rh
    (A Z η : ℝ → ℝ)
    (hdecomp : ∀ x : ℝ, A x = Z x + η x)
    (hZ_even : ∀ x : ℝ, Z (1 - x) = Z x) :
    (∀ x : ℝ, oddProj A x = oddProj η x) ∧
    ((∀ x : ℝ, oddProj η x = 0) ↔ (∀ x : ℝ, η (1 - x) = η x)) := by
  constructor
  · intro x
    unfold oddProj
    rw [hdecomp x, hdecomp (1 - x), hZ_even x]
    ring
  · constructor
    · intro hodd x
      have h := hodd x
      unfold oddProj at h
      linarith
    · intro heven x
      unfold oddProj
      rw [heven x]
      ring

end PaperLean
