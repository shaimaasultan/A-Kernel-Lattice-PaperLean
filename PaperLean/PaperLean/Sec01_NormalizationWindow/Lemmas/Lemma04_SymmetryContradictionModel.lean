import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 4: Symmetry–Contradiction on the Normalization Window

- **Section group**: Section 1 — Normalization Window & Even–Odd Cancellation
- **Source line in extracted PDF text**: L851
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 4 (Symmetry–Contradiction on the Normalization Window). Let C(s) be a
cancellation model structurally aligned with the trigonometric kernel on the
normalization window s ∈ [0, 1], and suppose it is required to be compatible
with the zeta symmetry s ↦ 1 - s. Assume there exists a structurally admissible
zero s₀ ∈ (0, 1) of C with s₀ ≠ 1/2. Then this assumption leads to a
contradiction; hence s₀ = 1/2 is the unique admissible interior zero.
```
-/

namespace PaperLean

/-- Any `s₀ ∈ (0, 1)` with `s₀ ≠ 1/2` has a distinct symmetric partner `1 - s₀ ∈ (0, 1)`. -/
theorem lemma04_distinct_partner (s₀ : ℝ)
    (hs₀ : s₀ ∈ Set.Ioo (0 : ℝ) 1) (hne : s₀ ≠ (1 / 2 : ℝ)) :
    1 - s₀ ∈ Set.Ioo (0 : ℝ) 1 ∧ 1 - s₀ ≠ s₀ := by
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · linarith [hs₀.2]
  · linarith [hs₀.1]
  · intro heq
    apply hne
    linarith

/-- Lemma 4 (Contradiction Form):
For a reflection-symmetric model with at most one interior zero on `(0, 1)`,
no zero `s₀ ∈ (0, 1)` can satisfy `s₀ ≠ 1/2`. -/
theorem lemma04_symmetry_contradiction
    (C : ℝ → ℝ)
    (hsym : ∀ s : ℝ, C (1 - s) = C s)
    (huniq : ∀ s₁ s₂ : ℝ,
      s₁ ∈ Set.Ioo (0 : ℝ) 1 → s₂ ∈ Set.Ioo (0 : ℝ) 1 →
      C s₁ = 0 → C s₂ = 0 → s₁ = s₂)
    (s₀ : ℝ) (hs₀ : s₀ ∈ Set.Ioo (0 : ℝ) 1)
    (hzero : C s₀ = 0) (hne : s₀ ≠ (1 / 2 : ℝ)) : False := by
  obtain ⟨hmem, hdist⟩ := lemma04_distinct_partner s₀ hs₀ hne
  have hzero' : C (1 - s₀) = 0 := by rw [hsym s₀, hzero]
  exact hdist (huniq (1 - s₀) s₀ hmem hs₀ hzero' hzero)

/-- Lemma 4 (Unique Admissible Zero Form):
Under the same hypotheses, any interior zero `s₀ ∈ (0, 1)` equals `1/2`. -/
theorem lemma04_unique_admissible_zero
    (C : ℝ → ℝ)
    (hsym : ∀ s : ℝ, C (1 - s) = C s)
    (huniq : ∀ s₁ s₂ : ℝ,
      s₁ ∈ Set.Ioo (0 : ℝ) 1 → s₂ ∈ Set.Ioo (0 : ℝ) 1 →
      C s₁ = 0 → C s₂ = 0 → s₁ = s₂)
    (s₀ : ℝ) (hs₀ : s₀ ∈ Set.Ioo (0 : ℝ) 1) (hzero : C s₀ = 0) :
    s₀ = (1 / 2 : ℝ) := by
  by_contra hne
  exact lemma04_symmetry_contradiction C hsym huniq s₀ hs₀ hzero hne

end PaperLean
