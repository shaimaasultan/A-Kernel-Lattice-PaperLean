import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 28: Even–Odd Cancellation and Height Invariance

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L3672
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 28. Define C(s) := ∫₀^{s/2} η_even(u) du - η_odd(s/2).
Then C(s) = 0 ↔ ∫₀^{s/2} η_even(u) du = η_odd(s/2), and this condition is
invariant under any coordinate reparametrization mapping a parameter to height s.
```
-/

namespace PaperLean

/-- Half-interval cancellation functional `C(s) = ∫₀^{s/2} η_even(u) du - η_odd(s/2)`. -/
noncomputable def halfCancelC (η_even η_odd : ℝ → ℝ) (s : ℝ) : ℝ :=
  (∫ u in (0 : ℝ)..(s / 2), η_even u) - η_odd (s / 2)

/-- Lemma 28: Exact balance characterization and reparametrization invariance. -/
theorem lemma28_even_odd_height_invariance
    {α : Type*} (η_even η_odd : ℝ → ℝ) (φ : α → ℝ) (p : α) (s : ℝ) (hφ : φ p = s) :
    (halfCancelC η_even η_odd s = 0 ↔
      (∫ u in (0 : ℝ)..(s / 2), η_even u) = η_odd (s / 2)) ∧
    (halfCancelC η_even η_odd (φ p) = 0 ↔ halfCancelC η_even η_odd s = 0) := by
  refine ⟨sub_eq_zero, ?_⟩
  rw [hφ]

end PaperLean
