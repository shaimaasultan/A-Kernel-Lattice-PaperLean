# Checklist — Section 1 — Normalization Window & Even–Odd Cancellation

- **Total items**: 11
- **Proved (no `sorry`)**: 11
- **Pending proof (`sorry` scaffold)**: 0

| Done | ID | Title | Proof File | Status |
|:---:|---|---|---|---|
| [x] | Lemma 1 | Symmetry–Contradiction Lemma on the Normalization Window | [`Lemma01_SymmetryContradictionLemmaOnTheNormali.lean`](./Lemmas/Lemma01_SymmetryContradictionLemmaOnTheNormali.lean) | Proved (`intervalIntegral` & reflection symmetry) |
| [x] | Lemma 2 | Normalization Window via Reciprocal Folding | [`Lemma02_NormalizationWindowViaReciprocalFoldin.lean`](./Lemmas/Lemma02_NormalizationWindowViaReciprocalFoldin.lean) | Proved via FTC / `intervalIntegral` |
| [x] | Lemma 3 | Necessity of the Normalization Window for the General Integral Form | [`Lemma03_NecessityOfTheNormalizationWindowForTh.lean`](./Lemmas/Lemma03_NecessityOfTheNormalizationWindowForTh.lean) | Proved (`Real.sin_eq_zero_iff` & periodicity) |
| [x] | Lemma 4 | Symmetry–Contradiction on the Normalization Window | [`Lemma04_SymmetryContradictionOnTheNormalizatio.lean`](./Lemmas/Lemma04_SymmetryContradictionOnTheNormalizatio.lean) | Proved (partner distinctness & contradiction) |
| [x] | Corollary 1 | Completeness of the Normalization Window | [`Corollary01_CompletenessOfTheNormalizationWindow.lean`](./Corollaries/Corollary01_CompletenessOfTheNormalizationWindow.lean) | Proved (`Real.sin_eq_zero_iff` & translates) |
| [x] | Lemma 5 | Dual Trigonometric Cancellation Kernels | [`Lemma05_DualTrigonometricCancellationKernels.lean`](./Lemmas/Lemma05_DualTrigonometricCancellationKernels.lean) | Proved via `Real.integral_cos` & `Real.integral_sin` |
| [x] | Lemma 6 | Dual Even–Odd Cancellation Pattern for η | [`Lemma06_DualEvenOddCancellationPatternFor.lean`](./Lemmas/Lemma06_DualEvenOddCancellationPatternFor.lean) | Proved (`sub_eq_zero` & trig instance) |
| [x] | Lemma 7 | Even–Odd Cancellation and Height Invariance | [`Lemma07_EvenOddCancellationAndHeightInvariance.lean`](./Lemmas/Lemma07_EvenOddCancellationAndHeightInvariance.lean) | Proved (origin, balance & reparam invariance) |
| [x] | Theorem 1 | Normalization Completeness | [`Theorem01_NormalizationCompleteness.lean`](./Theorems/Theorem01_NormalizationCompleteness.lean) | Proved (origin, template & trig instance) |
| [x] | Corollary 2 | Normalization Completeness for ζ, η, and Φ | [`Corollary02_NormalizationCompletenessForAnd.lean`](./Corollaries/Corollary02_NormalizationCompletenessForAnd.lean) | Proved (simultaneous `ζ`, `η`, `Φ` completeness) |
| [x] | Corollary 3 | Structural Uniqueness of the Cancellation Point | [`Corollary03_StructuralUniquenessOfTheCancellationP.lean`](./Corollaries/Corollary03_StructuralUniquenessOfTheCancellationP.lean) | Proved (harmonic half-integral & midpoint uniqueness) |

[← Back to Master Checklist](../../checklist.md)
