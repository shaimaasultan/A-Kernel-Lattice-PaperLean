import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 8: Exceptional Values of `a` and Exclusion of Trigonometric Zeros

- **Section group**: Sections 2–4 — Kernel Construction, Exceptional Set & Lattice Calibration
- **Source line in extracted PDF text**: L1952
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 8 (Exceptional values of a and exclusion of trigonometric zeros). Define
  E := E_pole ∪ E_trig,
where
  E_pole := {a > 0 : a n = π k or a - a n = π k for some k ∈ ℤ, n ∈ ℤ \ {0, 1}},
  E_trig := {a > 0 : a n = π/2 + π k or a - a n = π/2 + π k for some k ∈ ℤ, n ∈ ℤ \ {0, 1}}.
Then E is a countable subset of (0, ∞).
```
-/

namespace PaperLean

/-- The pole exceptional set `E_pole` over `a > 0` (excluding degenerate `n ∈ {0, 1}`). -/
def E_pole : Set ℝ :=
  { a : ℝ | 0 < a ∧ ∃ (k n : ℤ), n ≠ 0 ∧ n ≠ 1 ∧
      (a * n = k * Real.pi ∨ a - a * n = k * Real.pi) }

/-- The trigonometric-zero exceptional set `E_trig` over `a > 0`. -/
def E_trig : Set ℝ :=
  { a : ℝ | 0 < a ∧ ∃ (k n : ℤ), n ≠ 0 ∧ n ≠ 1 ∧
      (a * n = Real.pi / 2 + k * Real.pi ∨ a - a * n = Real.pi / 2 + k * Real.pi) }

private lemma subsingleton_mul_eq (c rhs : ℝ) (hc : c ≠ 0) :
    { a : ℝ | c * a = rhs }.Subsingleton := by
  intro a₁ ha₁ a₂ ha₂
  exact mul_left_cancel₀ hc (ha₁.trans ha₂.symm)

/-- Lemma 8 (Countability): `E_pole ∪ E_trig` is countable. -/
theorem lemma08_exceptional_set_countable :
    (E_pole ∪ E_trig).Countable := by
  have hsub : ∀ p : ℤ × ℤ,
      ({ a : ℝ | p.2 ≠ 0 ∧ p.2 ≠ 1 ∧ (a * p.2 = p.1 * Real.pi ∨ a - a * p.2 = p.1 * Real.pi) } ∪
       { a : ℝ | p.2 ≠ 0 ∧ p.2 ≠ 1 ∧ (a * p.2 = Real.pi / 2 + p.1 * Real.pi ∨
                                       a - a * p.2 = Real.pi / 2 + p.1 * Real.pi) }).Countable := by
    intro ⟨k, n⟩
    by_cases hdeg : n = 0 ∨ n = 1
    · have hempty :
          ({ a : ℝ | n ≠ 0 ∧ n ≠ 1 ∧ (a * n = k * Real.pi ∨ a - a * n = k * Real.pi) } ∪
           { a : ℝ | n ≠ 0 ∧ n ≠ 1 ∧ (a * n = Real.pi / 2 + k * Real.pi ∨
                                       a - a * n = Real.pi / 2 + k * Real.pi) }) = ∅ := by
        ext a; simp [hdeg]
        rcases hdeg with rfl | rfl <;> simp
      rw [hempty]; exact Set.countable_empty
    · push_neg at hdeg
      obtain ⟨hn0, hn1⟩ := hdeg
      have hr0 : (n : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hn0
      have hr1 : (1 - (n : ℝ)) ≠ 0 := by
        intro h; apply hn1
        have : (n : ℝ) = 1 := by linarith
        exact_mod_cast this
      have h1 := ((subsingleton_mul_eq (n : ℝ) (k * Real.pi) hr0).countable)
      have h2 := ((subsingleton_mul_eq (1 - (n : ℝ)) (k * Real.pi) hr1).countable)
      have h3 := ((subsingleton_mul_eq (n : ℝ) (Real.pi / 2 + k * Real.pi) hr0).countable)
      have h4 := ((subsingleton_mul_eq (1 - (n : ℝ)) (Real.pi / 2 + k * Real.pi) hr1).countable)
      refine ((h1.union h2).union (h3.union h4)).mono ?_
      intro a ha
      rcases ha with ⟨_, _, h | h⟩ | ⟨_, _, h | h⟩
      · exact Or.inl (Or.inl (by dsimp; linarith))
      · exact Or.inl (Or.inr (by dsimp; linarith))
      · exact Or.inr (Or.inl (by dsimp; linarith))
      · exact Or.inr (Or.inr (by dsimp; linarith))
  refine (Set.countable_iUnion hsub).mono ?_
  intro a ha
  simp only [Set.mem_iUnion, Set.mem_union, Set.mem_setOf_eq, Prod.exists]
  rcases ha with ⟨_, k, n, h0, h1, h⟩ | ⟨_, k, n, h0, h1, h⟩
  · exact ⟨k, n, Or.inl ⟨h0, h1, h⟩⟩
  · exact ⟨k, n, Or.inr ⟨h0, h1, h⟩⟩

end PaperLean
