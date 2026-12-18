# Checklist — Appendices A–B — Symmetry–Lock Deformation & Dependency Map

- **Total items**: 18
- **Proved (no `sorry`)**: 18
- **Pending proof (`sorry` scaffold)**: 0

| Done | ID | Title | Proof File | Status |
|:---:|---|---|---|---|
| [x] | Lemma 33 | Nonvanishing Factor | [`Lemma33_NonvanishingFactor.lean`](./Lemmas/Lemma33_NonvanishingFactor.lean) | Proved via `mul_ne_zero` (phase nonvanishing hypothesis explicit) |
| [x] | Lemma 34 | Algebraic Constraint | [`Lemma34_AlgebraicConstraint.lean`](./Lemmas/Lemma34_AlgebraicConstraint.lean) | Proved via `sub_eq_zero` |
| [x] | Lemma 35 | Structure of the Deformed Kernel | [`Lemma35_StructureOfTheDeformedKernel.lean`](./Lemmas/Lemma35_StructureOfTheDeformedKernel.lean) | Proved by definitional equality (`rfl`) |
| [x] | Theorem 30 | Forward Implication | [`Theorem30_ForwardImplication.lean`](./Theorems/Theorem30_ForwardImplication.lean) | Proved via algebraic cancellation |
| [x] | Corollary 13 | Geometric Slice Condition | [`Corollary13_GeometricSliceCondition.lean`](./Corollaries/Corollary13_GeometricSliceCondition.lean) | Proved (`sq_nonneg`) |
| [x] | Lemma 36 | Geometric Slice Condition | [`Lemma36_GeometricSliceCondition.lean`](./Lemmas/Lemma36_GeometricSliceCondition.lean) | Proved (`sq_eq_sq_iff_eq_or_eq_neg`) |
| [x] | Lemma 37 | Algebraic Compatibility | [`Lemma37_AlgebraicCompatibility.lean`](./Lemmas/Lemma37_AlgebraicCompatibility.lean) | Proved (real slice compatibility) |
| [x] | Lemma 38 | Kernel Evaluation on a Symmetry Slice | [`Lemma38_KernelEvaluationOnASymmetrySlice.lean`](./Lemmas/Lemma38_KernelEvaluationOnASymmetrySlice.lean) | Proved (direct substitution) |
| [x] | Theorem 31 | Backward Implication | [`Theorem31_BackwardImplication.lean`](./Theorems/Theorem31_BackwardImplication.lean) | Proved via `simp` |
| [x] | Corollary 14 | Two–Way Equivalence on Admissible Slices | [`Corollary14_TwoWayEquivalenceOnAdmissibleSlices.lean`](./Corollaries/Corollary14_TwoWayEquivalenceOnAdmissibleSlices.lean) | Proved directly from slice condition |
| [x] | Theorem 32 | Symmetry–Lock Equivalence Criterion | [`Theorem32_SymmetryLockEquivalenceCriterion.lean`](./Theorems/Theorem32_SymmetryLockEquivalenceCriterion.lean) | Proved (conditional on `H ≠ 0` and `P = 0`) |
| [x] | Theorem 33 | No Off–Line Zeros in the Kernel–Lattice Framework | [`Theorem33_NoOffLineZerosInTheKernelLatticeFramew.lean`](./Theorems/Theorem33_NoOffLineZerosInTheKernelLatticeFramew.lean) | Proved (conditional algebraic core) |
| [x] | Lemma 39 | Dependency of Lemma A.1 | [`Lemma39_DependencyOfLemmaA1.lean`](./Lemmas/Lemma39_DependencyOfLemmaA1.lean) | Proved (`phaseFactorH` oddness & nonvanishing) |
| [x] | Lemma 40 | Dependency of Lemma A.2 | [`Lemma40_DependencyOfLemmaA2.lean`](./Lemmas/Lemma40_DependencyOfLemmaA2.lean) | Proved (slice collapse `g = 0 → S = 1/2`) |
| [x] | Lemma 41 | Dependency of Lemma A.3 | [`Lemma41_DependencyOfLemmaA3.lean`](./Lemmas/Lemma41_DependencyOfLemmaA3.lean) | Proved (delegates to Theorem 30) |
| [x] | Theorem 34 | Connection to Theorem 4.3 | [`Theorem34_ConnectionToTheorem43.lean`](./Theorems/Theorem34_ConnectionToTheorem43.lean) | Proved (even remainder drops under `oddProj`) |
| [x] | Theorem 35 | Connection to Theorem 6.5 | [`Theorem35_ConnectionToTheorem65.lean`](./Theorems/Theorem35_ConnectionToTheorem65.lean) | Proved (off-line odd oscillation contradiction) |
| [x] | Theorem 36 | Connection to Theorem 7.1 | [`Theorem36_ConnectionToTheorem71.lean`](./Theorems/Theorem36_ConnectionToTheorem71.lean) | Proved (conditional local equivalence) |

[← Back to Master Checklist](../../checklist.md)
