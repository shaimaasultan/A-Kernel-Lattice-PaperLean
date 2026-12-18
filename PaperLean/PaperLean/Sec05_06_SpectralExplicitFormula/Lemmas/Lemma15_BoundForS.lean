import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 15: Bound for `ξ'/ξ(s)` in Vertical Strips

- **Section group**: Sections 5–6 — Spectral Transform & Explicit Formula
- **Source line in extracted PDF text**: L2449
- **Formalization status**: Proved (conditional vertical-strip lift from `ζ'/ζ`, `Γ'/Γ`, and pole bounds; no `sorry`)

## Paper Statement
```text
Lemma 15 (Bound for ξ'/ξ(s) in vertical strips). Let 1/4 ≤ σ ≤ 3 and s = σ + it with |t| ≥ 2.
Then
  (ξ'/ξ)(s) = O(log(|t| + 3)),
with the implied constant depending only on the strip.
```

## Formalization Note
Because `ξ'/ξ(s)` has simple poles at the zeros of `ξ(s)`, the bound holds on points
avoiding zeros where the `ζ'/ζ` partial-fraction/Landau bound and the Stirling `Γ'/Γ`
bound apply. Here we prove the exact strip combination lemma lifting those standard
bounds to `ξ'/ξ(s)` with an explicit constant `C₁ + C₂ + 2`.
-/

namespace PaperLean

/-- Lemma 15 (Vertical-Strip Bound for `ξ'/ξ`): On `1/4 ≤ σ ≤ 3` and `|t| ≥ 2`, if
`L(s) = L_ζ(s) + L_Γ(s) + L_pole(s)` satisfies the standard logarithmic bounds for
`ζ'/ζ`, `Γ'/Γ`, and the poles at `s = 0, 1`, then `‖L(s)‖ ≤ C * log(|t| + 3)`. -/
theorem lemma15_log_deriv_strip_bound
    (L Lζ LΓ Lpole : ℂ → ℂ) (C₁ C₂ : ℝ)
    (hC₁ : 0 ≤ C₁) (hC₂ : 0 ≤ C₂)
    (hdecomp : ∀ s : ℂ, 1 / 4 ≤ s.re → s.re ≤ 3 → 2 ≤ |s.im| →
      L s = Lζ s + LΓ s + Lpole s)
    (hζ : ∀ s : ℂ, 1 / 4 ≤ s.re → s.re ≤ 3 → 2 ≤ |s.im| →
      ‖Lζ s‖ ≤ C₁ * Real.log (|s.im| + 3))
    (hΓ : ∀ s : ℂ, 1 / 4 ≤ s.re → s.re ≤ 3 → 2 ≤ |s.im| →
      ‖LΓ s‖ ≤ C₂ * Real.log (|s.im| + 3))
    (hpole : ∀ s : ℂ, 1 / 4 ≤ s.re → s.re ≤ 3 → 2 ≤ |s.im| →
      ‖Lpole s‖ ≤ 2) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ s : ℂ, 1 / 4 ≤ s.re → s.re ≤ 3 → 2 ≤ |s.im| →
      ‖L s‖ ≤ C * Real.log (|s.im| + 3) := by
  have hlog_ge_one : ∀ t : ℝ, 2 ≤ |t| → 1 ≤ Real.log (|t| + 3) := by
    intro t ht
    have h5 : Real.exp 1 ≤ |t| + 3 := by
      have he : Real.exp 1 < 3 := lt_trans Real.exp_one_lt_d9 (by norm_num)
      linarith
    exact (Real.le_log_iff_exp_le (by linarith)).mpr h5
  refine ⟨C₁ + C₂ + 2, by linarith, fun s h1 h2 h3 => ?_⟩
  have hlog := hlog_ge_one s.im h3
  rw [hdecomp s h1 h2 h3]
  have htri : ‖Lζ s + LΓ s + Lpole s‖ ≤ ‖Lζ s‖ + ‖LΓ s‖ + ‖Lpole s‖ := by
    calc ‖Lζ s + LΓ s + Lpole s‖
        ≤ ‖Lζ s + LΓ s‖ + ‖Lpole s‖ := norm_add_le _ _
      _ ≤ ‖Lζ s‖ + ‖LΓ s‖ + ‖Lpole s‖ := by gcongr; exact norm_add_le _ _
  calc ‖Lζ s + LΓ s + Lpole s‖
      ≤ ‖Lζ s‖ + ‖LΓ s‖ + ‖Lpole s‖ := htri
    _ ≤ C₁ * Real.log (|s.im| + 3) + C₂ * Real.log (|s.im| + 3) + 2 := by
        linarith [hζ s h1 h2 h3, hΓ s h1 h2 h3, hpole s h1 h2 h3]
    _ ≤ C₁ * Real.log (|s.im| + 3) + C₂ * Real.log (|s.im| + 3) +
        2 * Real.log (|s.im| + 3) := by linarith
    _ = (C₁ + C₂ + 2) * Real.log (|s.im| + 3) := by ring

end PaperLean
