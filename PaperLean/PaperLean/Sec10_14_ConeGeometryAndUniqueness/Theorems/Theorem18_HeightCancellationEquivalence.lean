import Mathlib
import PaperLean.Basic.Definitions

/-!
# Theorem 18: Height–Cancellation Equivalence

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L4420
- **Formalization status**: Proved (no `sorry`)
-/

namespace PaperLean

/-- Theorem 18: Any linearizing coordinate `s(t_n) = α n + β` (`α ≠ 0`) has constant
consecutive increment `α`, independent of `n`. -/
theorem theorem18_height_cancellation_equivalence
    (s : ℝ → ℝ) (t : ℕ → ℝ) (α β : ℝ)
    (hlin : ∀ n : ℕ, s (t n) = α * n + β) (n : ℕ) :
    s (t (n + 1)) - s (t n) = α := by
  rw [hlin (n + 1), hlin n]
  push_cast
  ring

end PaperLean
