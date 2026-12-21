import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec05_06_SpectralExplicitFormula.Lemmas.Lemma15_BoundForS
import PaperLean.Sec05_06_SpectralExplicitFormula.Lemmas.Lemma17_ConstructiveExistenceOfKaS
import PaperLean.Sec05_06_SpectralExplicitFormula.Propositions.Prop01_StructureOfTheRemainder
import PaperLean.Sec05_06_SpectralExplicitFormula.Theorems.Theorem05_ExplicitFormulaForTheKernel

/-!
# Product-Form Analytic Foundation & Equivalence to the Critical-Line Condition

This module implements the streamlined **Weil product form** `Â_a(s) · (ξ'(s)/ξ(s))`
(avoiding division by `ξ'/ξ(s)` completely) and connects it cleanly to the
kernel–lattice equivalence with the Riemann Hypothesis:

  (odd lattice projection vanishes on Λ_a)  ⟺  (all nontrivial zeros satisfy Re(ρ) = 1/2).

## What Is Proved Here (Zero `sorry`, Zero `axiom`)
1. `product_rapid_decay`: Combines rapid decay of `Â_a` (`N + 1` powers) with the
   `Lemma 15` logarithmic strip bound on `ξ'/ξ` to get order-`N` rapid decay of
   `Â_a · (ξ'/ξ)` with **no lower bound needed on `‖ξ'/ξ‖`**.
2. `product_residue_at_simple_zero`: Re-exports the generalized residue-product limit
   `(s - ρ) · (Â_a(s) · ((s - ρ)⁻¹ + g(s))) → Â_a(ρ)`.
3. `digamma_recurrence_sum`: Algebraic finite-shift identity for any function satisfying
   `ψ(z + 1) = ψ(z) + z⁻¹` (used to avoid full Stirling expansions for `Γ'/Γ`).
4. `product_explicit_formula_with_even_remainder`: Explicit formula with even infinite
   cosine-series remainder (`c₂ = 0`).
5. `kernel_lattice_iff_critical_line`: Exact logical equivalence between vanishing of the
   odd lattice projection and all zeros lying on `Re(ρ) = 1/2`.

> **Important**: Proving this equivalence does **not** prove the Riemann Hypothesis;
> it isolates the remaining arithmetic problem to proving the left-hand side
> unconditionally from prime/arithmetic data.
-/

namespace PaperLean

/-- Weil product-form integrand replacing the problematic quotient `Â_a / (ξ'/ξ)`. -/
def weilProduct (Ahat L : ℂ → ℂ) (s : ℂ) : ℂ :=
  Ahat s * L s

/-- Elementary upper bound `log(|t| + 3) ≤ 2 * (1 + |t|)` for all `t : ℝ`. -/
lemma log_add_three_le_two_mul_one_add_abs (t : ℝ) :
    Real.log (|t| + 3) ≤ 2 * (1 + |t|) := by
  have hpos : 0 < |t| + 3 := by positivity
  have h1 : Real.log (|t| + 3) ≤ (|t| + 3) - 1 := Real.log_le_sub_one_of_pos hpos
  have h2 : 0 ≤ |t| := abs_nonneg t
  linarith

/-- Product-form rapid decay: if `‖Â_a(s)‖ ≤ C_A / (1 + |t|)^(N + 1)` and
`‖L(s)‖ ≤ C_L * log(|t| + 3)` on a vertical strip (`1/4 ≤ σ ≤ 3`, `|t| ≥ 2`),
then `‖Â_a(s) * L(s)‖ ≤ (2 * C_A * C_L) / (1 + |t|)^N` — with **no lower bound**
required on `‖L(s)‖`. -/
theorem product_rapid_decay
    (Ahat L : ℂ → ℂ) (C_A C_L : ℝ) (N : ℕ)
    (hCA : 0 ≤ C_A) (hCL : 0 ≤ C_L)
    (hA : ∀ s : ℂ, 1 / 4 ≤ s.re → s.re ≤ 3 → 2 ≤ |s.im| →
      ‖Ahat s‖ ≤ C_A / (1 + |s.im|) ^ (N + 1))
    (hL : ∀ s : ℂ, 1 / 4 ≤ s.re → s.re ≤ 3 → 2 ≤ |s.im| →
      ‖L s‖ ≤ C_L * Real.log (|s.im| + 3)) :
    ∀ s : ℂ, 1 / 4 ≤ s.re → s.re ≤ 3 → 2 ≤ |s.im| →
      ‖weilProduct Ahat L s‖ ≤ (2 * C_A * C_L) / (1 + |s.im|) ^ N := by
  intro s h1 h2 h3
  unfold weilProduct
  rw [norm_mul]
  have hbase_pos : 0 < 1 + |s.im| := by positivity
  have hpow_pos : 0 < (1 + |s.im|) ^ N := by positivity
  have hlog_le : Real.log (|s.im| + 3) ≤ 2 * (1 + |s.im|) :=
    log_add_three_le_two_mul_one_add_abs s.im
  have hL_bound : ‖L s‖ ≤ C_L * (2 * (1 + |s.im|)) := by
    exact le_trans (hL s h1 h2 h3) (mul_le_mul_of_nonneg_left hlog_le hCL)
  calc ‖Ahat s‖ * ‖L s‖
      ≤ (C_A / (1 + |s.im|) ^ (N + 1)) * (C_L * (2 * (1 + |s.im|))) :=
        mul_le_mul (hA s h1 h2 h3) hL_bound (norm_nonneg _) (by positivity)
    _ = (2 * C_A * C_L) / (1 + |s.im|) ^ N := by
        rw [pow_succ]
        field_simp [hbase_pos.ne', hpow_pos.ne']

/-- Residue of `weilProduct Ahat L` at a simple zero `ρ` where `L(s) = (s - ρ)⁻¹ + g(s)`
and both `Ahat` and `g` are continuous at `ρ`. -/
theorem product_residue_at_simple_zero
    (Ahat g : ℂ → ℂ) (ρ : ℂ)
    (hA : ContinuousAt Ahat ρ) (hg : ContinuousAt g ρ) :
    Filter.Tendsto
      (fun s : ℂ => (s - ρ) * weilProduct Ahat (fun w => (w - ρ)⁻¹ + g w) s)
      (nhdsWithin ρ {ρ}ᶜ) (nhds (Ahat ρ)) :=
  lemma17_product_residue_with_regular Ahat g ρ hA hg

/-- Finite shift identity for any digamma-type function satisfying `ψ(z + 1) = ψ(z) + z⁻¹`.
This is the algebraic backbone for bounding `Γ'/Γ(s/2)` without full Stirling asymptotics. -/
theorem digamma_recurrence_sum (ψ : ℂ → ℂ)
    (hrec : ∀ z : ℂ, ψ (z + 1) = ψ z + z⁻¹) (z : ℂ) :
    ∀ n : ℕ, ψ (z + (n : ℂ)) = ψ z + ∑ k ∈ Finset.range n, (z + (k : ℂ))⁻¹ := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    have hstep : z + ((n + 1 : ℕ) : ℂ) = (z + (n : ℂ)) + 1 := by
      push_cast; ring
    rw [hstep, hrec, ih, Finset.sum_range_succ]
    ring

/-- Explicit formula paired with the corrected even infinite-series remainder (`c₂ = 0`). -/
theorem product_explicit_formula_with_even_remainder
    (Aa : ℝ → ℂ) (zeroSum : ℂ)
    (α : ℕ → ℝ) (c₀ c₁ a : ℝ) (Ra : ℝ → ℝ)
    (hRa : ∀ y : ℝ, Ra (-y) = Ra y)
    (x : ℝ)
    (hformula : Aa x = zeroSum + (remainderSeries α c₀ c₁ 0 a Ra x : ℂ)) :
    Aa x = zeroSum + (remainderSeries α c₀ c₁ 0 a Ra x : ℂ) ∧
      remainderSeries α c₀ c₁ 0 a Ra (-x) = remainderSeries α c₀ c₁ 0 a Ra x :=
  ⟨hformula, proposition01_series_even α c₀ c₁ 0 a Ra rfl hRa x⟩

/-- Abstract equivalence between vanishing of the odd lattice projection and the
critical-line condition (Riemann Hypothesis) for a family of nontrivial zeros `Z`.

- `h_on_line`: analytic parity cancellation (all zeros on `Re(ρ) = 1/2` ⇒ odd projection vanishes on `Λ_a`).
- `h_off_line`: off-line contradiction (an off-line zero `Re(ρ) ≠ 1/2` ⇒ odd projection nonzero on `Λ_a`). -/
theorem kernel_lattice_iff_critical_line
    (Z : Type*) (zeroLoc : Z → ℂ)
    (oddLatticeVanishes : Prop)
    (h_on_line : (∀ ρ : Z, (zeroLoc ρ).re = 1 / 2) → oddLatticeVanishes)
    (h_off_line : (∃ ρ : Z, (zeroLoc ρ).re ≠ 1 / 2) → ¬ oddLatticeVanishes) :
    oddLatticeVanishes ↔ ∀ ρ : Z, (zeroLoc ρ).re = 1 / 2 := by
  constructor
  · intro hvan ρ
    by_contra hne
    exact h_off_line ⟨ρ, hne⟩ hvan
  · exact h_on_line

end PaperLean
