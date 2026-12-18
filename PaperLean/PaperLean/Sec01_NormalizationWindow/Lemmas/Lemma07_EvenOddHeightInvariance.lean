import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec01_NormalizationWindow.Lemmas.Lemma06_DualEvenOddCancellation

/-!
# Lemma 7: Even–Odd Cancellation and Height Invariance

- **Section group**: Section 1 — Normalization Window & Even–Odd Cancellation
- **Source line in extracted PDF text**: L1112
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 7 (Even–Odd Cancellation and Height Invariance). Let η(s) = η_even(s) +
η_odd(s) with η_even(0) = 1, and define
  D(s) := ∫₀ˢ η_odd(u) du - (1 - η_even(s)).
Along a sequence of heights s_n with D(s_n) = 0, the cancellation condition
depends only on the height progression {s_n} and is invariant under ambient
reparametrizations.
```
-/

namespace PaperLean

/-- Normalization property at the origin: when `η_even 0 = 1`, `D(0) = 0`. -/
theorem lemma07_zero_at_origin (η_odd η_even : ℝ → ℝ) (h0 : η_even 0 = 1) :
    dualCancelD η_odd η_even 1 0 = 0 := by
  unfold dualCancelD
  simp [h0]

/-- Balance identity at any height `s_n` where `D(s_n) = 0`. -/
theorem lemma07_cancellation_balance
    (η_odd η_even : ℝ → ℝ) (s : ℕ → ℝ) (n : ℕ)
    (hD : dualCancelD η_odd η_even 1 (s n) = 0) :
    (∫ u in (0 : ℝ)..s n, η_odd u) = 1 - η_even (s n) := by
  exact (lemma06_dual_cancellation_iff η_odd η_even 1 (s n)).mp hD

/-- Reparametrization invariance: for any coordinate map `φ : α → ℝ` yielding height `s = φ p`,
the cancellation condition depends solely on the height value `s`. -/
theorem lemma07_reparam_invariance
    {α : Type*} (η_odd η_even : ℝ → ℝ) (φ : α → ℝ) (p : α) (s : ℝ) (hφ : φ p = s) :
    dualCancelD η_odd η_even 1 (φ p) = 0 ↔ dualCancelD η_odd η_even 1 s = 0 := by
  rw [hφ]

end PaperLean
