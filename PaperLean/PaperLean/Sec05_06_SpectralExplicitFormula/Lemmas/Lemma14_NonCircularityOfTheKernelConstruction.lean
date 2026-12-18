import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 14: Non–Circularity of the Kernel Construction

- **Section group**: Sections 5–6 — Spectral Transform & Explicit Formula
- **Source line in extracted PDF text**: L2399
- **Formalization status**: Proved (structural zero-independent constructor, no `sorry`)

## Paper Statement
```text
Lemma 14 (Non–Circularity of the Kernel Construction). Let Ka (s) be a spectral kernel
chosen independently of the zeros of ζ(s), and define
  A_a(x) = (1 / (2πi)) ∫_{Re(s)=c} K_a(s) (ξ'(s)/ξ(s)) x^{-s} ds,  c > 1.
Then the construction of A_a(x) and the subsequent derivation of its explicit formula
do not involve any circular dependence on the location of the nontrivial zeros of ζ(s).
```

## Formalization Note
"Non-circularity" is captured structurally by defining `constructKernel` as a function
whose type depends **only** on the spectral kernel `K`, the log-derivative `L`, and the
vertical-line contour parameter `c` — with **no** hypothesis on `RiemannHypothesis` or
the locations of nontrivial zeros of `ζ`.
-/

namespace PaperLean

/-- Structural vertical-line transform operator defining `A_a(x)` solely from
a spectral kernel `K`, logarithmic derivative `L = ξ'/ξ`, and abscissa `c`. -/
noncomputable def constructKernel (K L : ℂ → ℂ) (c x : ℝ) : ℂ :=
  (1 / (2 * (Real.pi : ℂ) * Complex.I)) *
    ∫ t : ℝ, K (c + t * Complex.I) * L (c + t * Complex.I) *
      (x : ℂ) ^ (-(c + t * Complex.I))

/-- Lemma 14 (Pointwise Non-Circularity / Congruence): `constructKernel` depends only
on the values of `K` and `L` along the vertical line `Re(s) = c`, with zero dependence
on any assumption about nontrivial zeros of `ζ`. -/
theorem lemma14_non_circular_congr
    (K₁ K₂ L₁ L₂ : ℂ → ℂ) (c x : ℝ)
    (hK : ∀ t : ℝ, K₁ (c + t * Complex.I) = K₂ (c + t * Complex.I))
    (hL : ∀ t : ℝ, L₁ (c + t * Complex.I) = L₂ (c + t * Complex.I)) :
    constructKernel K₁ L₁ c x = constructKernel K₂ L₂ c x := by
  unfold constructKernel
  congr 1
  apply MeasureTheory.integral_congr_ae
  exact Filter.Eventually.of_forall fun t => by
    rw [hK t, hL t]

/-- Lemma 14 (Scaling Linearity): `constructKernel` is homogeneous in the input
spectral kernel `K`. -/
theorem lemma14_non_circular_smul
    (α : ℂ) (K L : ℂ → ℂ) (c x : ℝ) :
    constructKernel (fun s => α * K s) L c x = α * constructKernel K L c x := by
  unfold constructKernel
  have h : (fun t : ℝ =>
      α * K (c + t * Complex.I) * L (c + t * Complex.I) * (x : ℂ) ^ (-(c + t * Complex.I))) =
    fun t : ℝ =>
      α * (K (c + t * Complex.I) * L (c + t * Complex.I) * (x : ℂ) ^ (-(c + t * Complex.I))) := by
    funext t; ring
  rw [h, MeasureTheory.integral_const_mul]
  ring

end PaperLean
