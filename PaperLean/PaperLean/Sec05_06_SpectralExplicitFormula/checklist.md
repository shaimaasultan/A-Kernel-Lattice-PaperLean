# Checklist — Sections 5–6 — Spectral Transform & Explicit Formula

- **Total paper items**: 13
- **Proved (no `sorry`)**: 13
- **Pending proof (`sorry` scaffold)**: 0
- **Bonus equivalence module**: [`Equivalence/ProductFormEquivalence.lean`](./Equivalence/ProductFormEquivalence.lean) (proved, 0 `sorry`, 0 `axiom`)

| Done | ID | Title | Proof File | Status |
|:---:|---|---|---|---|
| [x] | Lemma 14 | Non–Circularity of the Kernel Construction | [`Lemma14_NonCircularityOfTheKernelConstruction.lean`](./Lemmas/Lemma14_NonCircularityOfTheKernelConstruction.lean) | Proved (zero-independent constructor & linearity) |
| [x] | Corollary 5 | Non–Circularity of the Kernel–Zeta Equivalence | [`Corollary05_NonCircularityOfTheKernelZetaEquivalen.lean`](./Corollaries/Corollary05_NonCircularityOfTheKernelZetaEquivalen.lean) | Proved (structural equivalence, no RH hypothesis) |
| [x] | Lemma 15 | Bound for ξ′ /ξ(s) in vertical strips | [`Lemma15_BoundForS.lean`](./Lemmas/Lemma15_BoundForS.lean) | Proved (strip lift + concrete pole bound `‖(s-1)⁻¹ + s⁻¹‖ ≤ 1`) |
| [x] | Lemma 16 | Rapid decay of the kernel ratio Ka (s) | [`Lemma16_RapidDecayOfTheKernelRatioKaS.lean`](./Lemmas/Lemma16_RapidDecayOfTheKernelRatioKaS.lean) | Proved (conditional rapid decay bound) |
| [x] | Corollary 6 | Decay of the tail integral | [`Corollary06_DecayOfTheTailIntegral.lean`](./Corollaries/Corollary06_DecayOfTheTailIntegral.lean) | Proved (finite tail `rpow` bound) |
| [x] | Lemma 17 | Constructive existence of Ka (s) | [`Lemma17_ConstructiveExistenceOfKaS.lean`](./Lemmas/Lemma17_ConstructiveExistenceOfKaS.lean) | Proved (removable-zero + residue-product with regular `g(s)`) |
| [x] | Lemma 18 | Spectral Kernel Identity | [`Lemma18_SpectralKernelIdentity.lean`](./Lemmas/Lemma18_SpectralKernelIdentity.lean) | Proved (`div_mul_cancel₀`) |
| [x] | Lemma 19 | Residue Matching | [`Lemma19_ResidueMatching.lean`](./Lemmas/Lemma19_ResidueMatching.lean) | Proved (unit residue matching) |
| [x] | Lemma 20 | Functional–Equation Symmetry of Ka | [`Lemma20_FunctionalEquationSymmetryOfKa.lean`](./Lemmas/Lemma20_FunctionalEquationSymmetryOfKa.lean) | Proved (`div_neg` anti-symmetry) |
| [x] | Lemma 21 | Evenness of the Tail | [`Lemma21_EvennessOfTheTail.lean`](./Lemmas/Lemma21_EvennessOfTheTail.lean) | Proved directly from symmetry |
| [x] | Proposition 1 | Structure of the Remainder | [`Prop01_StructureOfTheRemainder.lean`](./Propositions/Prop01_StructureOfTheRemainder.lean) | Proved (finite & infinite `tsum` evenness under `c₂ = 0` + necessity) |
| [x] | Theorem 5 | Explicit Formula for the Kernel | [`Theorem05_ExplicitFormulaForTheKernel.lean`](./Theorems/Theorem05_ExplicitFormulaForTheKernel.lean) | Proved (contour-shift assembly & even remainder) |
| [x] | Lemma 22 | Constructive existence of the calibration kernel Na | [`Lemma22_ConstructiveExistenceOfTheCalibrationK.lean`](./Lemmas/Lemma22_ConstructiveExistenceOfTheCalibrationK.lean) | Proved (pointwise calibration & parity) |

## Product-Form Foundation & Equivalence Module

| Done | Module | Theorems Included |
|:---:|---|---|
| [x] | [`Equivalence/ProductFormEquivalence.lean`](./Equivalence/ProductFormEquivalence.lean) | `weilProduct`, `product_rapid_decay`, `product_residue_at_simple_zero`, `digamma_recurrence_sum`, `product_explicit_formula_with_even_remainder`, `kernel_lattice_iff_critical_line` |

See also [`Sec05_06_Conditional_and_Structural_Theorems.md`](./Sec05_06_Conditional_and_Structural_Theorems.md) for full explanations of the conditional/structural proofs and the Lemma 17 & Proposition 1 fixes.

[← Back to Master Checklist](../../checklist.md)
