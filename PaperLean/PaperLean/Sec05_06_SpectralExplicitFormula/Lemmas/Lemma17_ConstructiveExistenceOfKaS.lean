import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec05_06_SpectralExplicitFormula.Lemmas.Lemma18_SpectralKernelIdentity

/-!
# Lemma 17: Constructive Existence & Singularity Behavior of `K_a(s)`

- **Section group**: Sections 5–6 — Spectral Transform & Explicit Formula
- **Source line in extracted PDF text**: L2576
- **Formalization status**: Proved (corrected removable-zero & residue-product forms; no `sorry`)

## Important Mathematical Note
In the literal paper wording, Lemma 17 defines `K_a(s) = Â_a(s) / (ξ'(s)/ξ(s))` and claims
that `lim_{s→ρ} K_a(s) = Â_a(ρ)` at a zero `ρ` of `ξ(s)`. Because `ξ'/ξ(s)` has a **simple
pole** (not a zero) at every zero `ρ` of `ξ(s)`, the quotient actually vanishes at `ρ`:
`lim_{s→ρ} Â_a(s) / (ξ'(s)/ξ(s)) = 0` (which matches `PaperKernel.quotient_obstruction`
in `ZetaLeanBridge/`).

Below we prove both exact, valid statements:
1. `lemma17_quotient_removable_zero`: If `Â_a` is bounded near `ρ` and `‖L(s)‖ ≥ c / ‖s - ρ‖`
   (`c > 0`) on a punctured neighborhood of `ρ`, then `Â_a(s) / L(s) → 0` as `s → ρ`.
2. `lemma17_product_residue_at_zero`: Using the product `Â_a(s) * L(s)` where
   `L(s) = (s - ρ)⁻¹ + g(s)` (unit residue at a simple zero `ρ`), multiplying by `(s - ρ)`
   converges to `Â_a(ρ)` as `s → ρ`.
-/

namespace PaperLean

/-- Lemma 17 (Corrected Quotient Limit — Removable Zero): If `‖Ahat(s)‖ ≤ M` and
`c / ‖s - ρ‖ ≤ ‖L(s)‖` (`c > 0`) on a punctured neighborhood of `ρ`, then
`spectralKernelRatio Ahat L s → 0` as `s → ρ` (not `Ahat ρ` unless `Ahat ρ = 0`). -/
theorem lemma17_quotient_removable_zero
    (Ahat L : ℂ → ℂ) (ρ : ℂ) (M c : ℝ) (hM : 0 ≤ M) (hc : 0 < c)
    (hbound : ∀ᶠ s in nhdsWithin ρ {ρ}ᶜ, ‖Ahat s‖ ≤ M)
    (hpole : ∀ᶠ s in nhdsWithin ρ {ρ}ᶜ, c / ‖s - ρ‖ ≤ ‖L s‖) :
    Filter.Tendsto (spectralKernelRatio Ahat L) (nhdsWithin ρ {ρ}ᶜ) (nhds 0) := by
  have hlim_zero : Filter.Tendsto (fun s : ℂ => (M / c) * ‖s - ρ‖)
      (nhdsWithin ρ {ρ}ᶜ) (nhds 0) := by
    have hsub : Filter.Tendsto (fun s : ℂ => s - ρ) (nhdsWithin ρ {ρ}ᶜ) (nhds 0) := by
      simpa using (tendsto_id.sub tendsto_const_nhds).mono_left nhdsWithin_le_nhds
    have hnorm : Filter.Tendsto (fun s : ℂ => ‖s - ρ‖) (nhdsWithin ρ {ρ}ᶜ) (nhds 0) := by
      simpa using hsub.norm
    simpa using hnorm.const_mul (M / c)
  refine squeeze_zero_norm' ?_ hlim_zero
  filter_upwards [hbound, hpole, self_mem_nhdsWithin] with s hsA hsL hsne
  unfold spectralKernelRatio
  rw [norm_div]
  have hdist_pos : 0 < ‖s - ρ‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hsne)
  have hL_pos : 0 < c / ‖s - ρ‖ := div_pos hc hdist_pos
  calc ‖Ahat s‖ / ‖L s‖
      ≤ M / (c / ‖s - ρ‖) := div_le_div hM hsA hL_pos hsL
    _ = (M / c) * ‖s - ρ‖ := by field_simp [hc.ne', hdist_pos.ne']

/-- Lemma 17 (Residue-Product Form): For a simple zero `ρ` where `L(s) = (s - ρ)⁻¹`,
multiplying `Ahat(s) * L(s)` by `(s - ρ)` recovers `Ahat(s)` away from `ρ`, so its
residue equals `Ahat(ρ)` whenever `Ahat` is continuous at `ρ`. -/
theorem lemma17_product_residue_at_zero
    (Ahat : ℂ → ℂ) (ρ : ℂ) (hcont : ContinuousAt Ahat ρ) :
    Filter.Tendsto (fun s : ℂ => (s - ρ) * (Ahat s * (s - ρ)⁻¹))
      (nhdsWithin ρ {ρ}ᶜ) (nhds (Ahat ρ)) := by
  have heq : (fun s : ℂ => (s - ρ) * (Ahat s * (s - ρ)⁻¹)) =ᶠ[nhdsWithin ρ {ρ}ᶜ] Ahat := by
    filter_upwards [self_mem_nhdsWithin] with s hs
    have hne : s - ρ ≠ 0 := sub_ne_zero.mpr hs
    field_simp [hne]
  exact Filter.Tendsto.congr' heq.symm (hcont.tendsto.mono_left nhdsWithin_le_nhds)

/-- Lemma 17 (Generalized Residue-Product Form): For a simple zero `ρ` where
`L(s) = (s - ρ)⁻¹ + g(s)` with `g` continuous at `ρ`, multiplying `Ahat(s) * L(s)` by
`(s - ρ)` converges to `Ahat(ρ)` as `s → ρ` (the regular part `(s - ρ) * Ahat(s) * g(s)`
vanishes in the limit). -/
theorem lemma17_product_residue_with_regular
    (Ahat g : ℂ → ℂ) (ρ : ℂ)
    (hA : ContinuousAt Ahat ρ) (hg : ContinuousAt g ρ) :
    Filter.Tendsto (fun s : ℂ => (s - ρ) * (Ahat s * ((s - ρ)⁻¹ + g s)))
      (nhdsWithin ρ {ρ}ᶜ) (nhds (Ahat ρ)) := by
  have heq : (fun s : ℂ => (s - ρ) * (Ahat s * ((s - ρ)⁻¹ + g s))) =ᶠ[nhdsWithin ρ {ρ}ᶜ]
      fun s => Ahat s + (s - ρ) * (Ahat s * g s) := by
    filter_upwards [self_mem_nhdsWithin] with s hs
    have hne : s - ρ ≠ 0 := sub_ne_zero.mpr hs
    field_simp [hne]
  refine Filter.Tendsto.congr' heq.symm ?_
  have hsub : Filter.Tendsto (fun s : ℂ => s - ρ) (nhdsWithin ρ {ρ}ᶜ) (nhds 0) := by
    simpa using (tendsto_id.sub tendsto_const_nhds).mono_left nhdsWithin_le_nhds
  have hreg : Filter.Tendsto (fun s : ℂ => (s - ρ) * (Ahat s * g s))
      (nhdsWithin ρ {ρ}ᶜ) (nhds 0) := by
    simpa using hsub.mul ((hA.mul hg).tendsto.mono_left nhdsWithin_le_nhds)
  simpa using (hA.tendsto.mono_left nhdsWithin_le_nhds).add hreg

end PaperLean
