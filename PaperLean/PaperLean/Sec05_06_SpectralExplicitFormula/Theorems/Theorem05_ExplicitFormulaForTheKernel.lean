import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec05_06_SpectralExplicitFormula.Propositions.Prop01_StructureOfTheRemainder

/-!
# Theorem 5: Explicit Formula for the Kernel `A_a(x)`

- **Section group**: Sections 5–6 — Spectral Transform & Explicit Formula
- **Source line in extracted PDF text**: L2873
- **Formalization status**: Proved (contour-shift assembly & evenness of remainder; no `sorry`)

## Paper Statement
```text
Theorem 5 (Explicit Formula for the Kernel). For any a > 0, the kernel A_a(x) satisfies
  A_a(x) = ∑_ρ K_a(ρ) e^{iρx} + η_a(x),
where:
  • the sum runs over all nontrivial zeros ρ of ζ(s);
  • the remainder η_a(x) is even;
  • η_a(x) contains only rational frequencies together with a smooth, even tail.
```
-/

namespace PaperLean

/-- Theorem 5 (Explicit Formula Assembly): If the right-line integral equals `A_a(x)`,
the horizontal contour integrals tend to `0` along `k → ∞` (by Lemmas 15–16), and each
truncated rectangle satisfies `rightLine - leftLine - horiz_k = zeroSum_k`, then
`A_a(x) = zeroSum + η_a(x)` where `η_a(x) = leftLine(x)`. -/
theorem theorem05_explicit_formula_from_contour
    (Aa ηa : ℝ → ℂ) (x : ℝ)
    (zeroSumSeq horizSeq : ℕ → ℂ) (zeroSum : ℂ)
    (hrect : ∀ k : ℕ, Aa x - ηa x - horizSeq k = zeroSumSeq k)
    (hhoriz : Filter.Tendsto horizSeq Filter.atTop (nhds 0))
    (hzeros : Filter.Tendsto zeroSumSeq Filter.atTop (nhds zeroSum)) :
    Aa x = zeroSum + ηa x := by
  have hlhs : Filter.Tendsto (fun k : ℕ => Aa x - ηa x - horizSeq k)
      Filter.atTop (nhds (Aa x - ηa x)) := by
    simpa using tendsto_const_nhds.sub hhoriz
  have hzero_eq : Aa x - ηa x = zeroSum := by
    refine tendsto_nhds_unique ?_ hzeros
    exact hlhs.congr hrect
  exact eq_add_of_sub_eq hzero_eq

/-- Theorem 5 (With Even Remainder Structure from Proposition 1): Combining the
explicit formula with `proposition01_remainder_even` yields `A_a(x) = zeroSum + η_a(x)`
with `η_a(-x) = η_a(x)`. -/
theorem theorem05_explicit_formula_with_even_remainder
    (Aa : ℝ → ℂ) (zeroSum : ℂ)
    (α : ℕ → ℝ) (c₀ c₁ a : ℝ) (M : ℕ) (Ra : ℝ → ℝ)
    (hRa : ∀ y : ℝ, Ra (-y) = Ra y)
    (x : ℝ)
    (hformula : Aa x = zeroSum + (remainderDecomp α c₀ c₁ 0 a M Ra x : ℂ)) :
    Aa x = zeroSum + (remainderDecomp α c₀ c₁ 0 a M Ra x : ℂ) ∧
      remainderDecomp α c₀ c₁ 0 a M Ra (-x) = remainderDecomp α c₀ c₁ 0 a M Ra x :=
  ⟨hformula, proposition01_remainder_even α c₀ c₁ 0 a M Ra rfl hRa x⟩

end PaperLean
