import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 9: Exceptional Values of `a` (Half-Lattice Form)

- **Section group**: Sections 2–4 — Kernel Construction, Exceptional Set & Lattice Calibration
- **Source line in extracted PDF text**: L1980
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 9 (Exceptional values of a). Define
  E_half := { a > 0 : a = 2πk / n or a = 2πk / (2 - n) for some k, n ∈ ℤ }.
Then E_half is a countable subset of (0, ∞).
```
-/

namespace PaperLean

/-- The half-lattice exceptional set `E_half` from Lemma 9. -/
def E_half : Set ℝ :=
  { a : ℝ | 0 < a ∧ ∃ k n : ℤ,
      a = 2 * Real.pi * k / n ∨ a = 2 * Real.pi * k / (2 - n) }

/-- Lemma 9: `E_half` is countable (image of a countable index set `ℤ × ℤ`). -/
theorem lemma09_exceptional_values_countable :
    E_half.Countable := by
  have h1 : (Set.range (fun p : ℤ × ℤ => (2 * Real.pi * p.1 / p.2 : ℝ))).Countable :=
    Set.countable_range _
  have h2 : (Set.range (fun p : ℤ × ℤ => (2 * Real.pi * p.1 / (2 - p.2) : ℝ))).Countable :=
    Set.countable_range _
  refine (h1.union h2).mono ?_
  rintro a ⟨_, k, n, h | h⟩
  · exact Or.inl ⟨(k, n), h.symm⟩
  · exact Or.inr ⟨(k, n), h.symm⟩

end PaperLean
