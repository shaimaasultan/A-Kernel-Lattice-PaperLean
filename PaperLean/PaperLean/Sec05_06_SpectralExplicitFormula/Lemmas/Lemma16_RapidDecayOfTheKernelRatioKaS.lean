import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec05_06_SpectralExplicitFormula.Lemmas.Lemma18_SpectralKernelIdentity

/-!
# Lemma 16: Rapid Decay of the Kernel Ratio `K_a(s)`

- **Section group**: Sections 5–6 — Spectral Transform & Explicit Formula
- **Source line in extracted PDF text**: L2482
- **Formalization status**: Proved (conditional rapid-decay bound on vertical strips; no `sorry`)

## Paper Statement
```text
Lemma 16 (Rapid decay of the kernel ratio K_a(s)). Let A_a ∈ S(ℝ) be the calibration
kernel constructed in Section 2, and define
  K_a(s) = Â_a(s) / (ξ'(s)/ξ(s)).
Fix σ₀ ∈ (0, 1). For every integer N ≥ 1 there exists a constant C_{N,σ₀,a} > 0 such that
  |K_a(σ + it)| ≤ C_{N,σ₀,a} / (1 + |t|)^N   (σ₀ ≤ σ ≤ 1 - σ₀, |t| ≥ 2).
```
-/

namespace PaperLean

/-- Lemma 16: If the numerator `Â_a` satisfies rapid decay
`‖Â_a(s)‖ ≤ C_A / (1 + |s.im|)^N` on the strip `σ₀ ≤ Re(s) ≤ 1 - σ₀`, `|Im(s)| ≥ 2`,
and the denominator satisfies a uniform lower bound `m ≤ ‖L(s)‖` (`m > 0`) there,
then `K_a(s) = Â_a(s) / L(s)` satisfies rapid decay with constant `C_A / m`. -/
theorem lemma16_rapid_decay_kernel_ratio
    (Ahat L : ℂ → ℂ) (σ₀ C_A m : ℝ) (N : ℕ)
    (hCA : 0 < C_A) (hm : 0 < m)
    (hA : ∀ s : ℂ, σ₀ ≤ s.re → s.re ≤ 1 - σ₀ → 2 ≤ |s.im| →
      ‖Ahat s‖ ≤ C_A / (1 + |s.im|) ^ N)
    (hL : ∀ s : ℂ, σ₀ ≤ s.re → s.re ≤ 1 - σ₀ → 2 ≤ |s.im| →
      m ≤ ‖L s‖) :
    ∃ C : ℝ, 0 < C ∧ ∀ s : ℂ, σ₀ ≤ s.re → s.re ≤ 1 - σ₀ → 2 ≤ |s.im| →
      ‖spectralKernelRatio Ahat L s‖ ≤ C / (1 + |s.im|) ^ N := by
  refine ⟨C_A / m, div_pos hCA hm, fun s h1 h2 h3 => ?_⟩
  unfold spectralKernelRatio
  rw [norm_div]
  have hden_pos : 0 < (1 + |s.im|) ^ N := by positivity
  have hLs_pos : 0 < ‖L s‖ := lt_of_lt_of_le hm (hL s h1 h2 h3)
  calc ‖Ahat s‖ / ‖L s‖
      ≤ (C_A / (1 + |s.im|) ^ N) / m := by
        exact div_le_div (by positivity) (hA s h1 h2 h3) hm (hL s h1 h2 h3)
    _ = (C_A / m) / (1 + |s.im|) ^ N := by ring

end PaperLean
