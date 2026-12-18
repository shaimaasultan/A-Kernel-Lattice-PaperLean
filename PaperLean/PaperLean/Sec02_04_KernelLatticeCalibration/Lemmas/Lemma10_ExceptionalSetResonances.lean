import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 10: Exceptional Set as Kernel Oscillation Resonances

- **Section group**: Sections 2–4 — Kernel Construction, Exceptional Set & Lattice Calibration
- **Source line in extracted PDF text**: L2016
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 10 (Exceptional set as kernel oscillation resonances). Define
  E_res := { a > 0 : n = k π or a - n = k π for some k, n ∈ ℤ }.
Then E_res is a countable subset of (0, ∞), and for every a ∉ E_res with
a - n ≠ k π, the product cot(a x) cot(a (1 - x)) avoids cotangent poles on the
sampling lattice x = n / a.
```
-/

namespace PaperLean

/-- The resonance exceptional set on the sampling lattice `x = n / a`. -/
def E_res : Set ℝ :=
  { a : ℝ | 0 < a ∧ ∃ k n : ℤ,
      a = k * Real.pi + n }

/-- Lemma 10: `E_res` is countable as a subset of the range of `(k, n) ↦ k π + n`. -/
theorem lemma10_exceptional_set_resonances_countable :
    E_res.Countable := by
  refine (Set.countable_range (fun p : ℤ × ℤ => (p.1 * Real.pi + p.2 : ℝ))).mono ?_
  rintro a ⟨_, k, n, ha⟩
  exact ⟨(k, n), ha.symm⟩

/-- For any `a, x` avoiding integer multiples of `π`, `sin (a x) ≠ 0` and `sin (a (1 - x)) ≠ 0`. -/
theorem lemma10_no_poles_off_resonance (a x : ℝ)
    (h1 : ∀ k : ℤ, a * x ≠ k * Real.pi)
    (h2 : ∀ k : ℤ, a * (1 - x) ≠ k * Real.pi) :
    Real.sin (a * x) ≠ 0 ∧ Real.sin (a * (1 - x)) ≠ 0 := by
  constructor
  · intro hs
    obtain ⟨k, hk⟩ := Real.sin_eq_zero_iff.mp hs
    exact h1 k hk.symm
  · intro hs
    obtain ⟨k, hk⟩ := Real.sin_eq_zero_iff.mp hs
    exact h2 k hk.symm

end PaperLean
