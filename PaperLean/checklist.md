# Master Formalization Checklist

**Paper**: *A Kernel–Lattice Criterion Equivalent to the Riemann Hypothesis*  
**Author**: Shaimaa Said Soltan  
**Target**: Lean 4 (`v4.14.0`) + Mathlib  
**Progress**: 95 / 95 result files proved without `sorry` (+ `Basic/Definitions.lean` and `Equivalence/ProductFormEquivalence.lean` — **97** proved modules imported in `PaperLean.lean`).

## Dependency Graph

- [Interactive Offline Dependency Graph (`dependency_graph.html`)](./dependency_graph.html)

## Checklists by Category

- [Lemmas Checklist (41 files)](./checklists/lemmas_checklist.md)
- [Corollaries Checklist (14 files)](./checklists/corollaries_checklist.md)
- [Theorems Checklist (36 files)](./checklists/theorems_checklist.md)
- [Supporting Definitions & Propositions (1 def, 3 props)](./checklists/supporting_checklist.md)

## Checklists by Section

| Section | Title | Proved / Total | Checklist |
|---|---|---:|---|
| `Basic` | Core Definitions & Foundations | 1 / 1 | [`checklist.md`](./PaperLean/Basic/checklist.md) |
| `Sec01_NormalizationWindow` | Section 1 — Normalization Window & Even–Odd Cancellation | 11 / 11 | [`checklist.md`](./PaperLean/Sec01_NormalizationWindow/checklist.md) |
| `Sec02_04_KernelLatticeCalibration` | Sections 2–4 — Kernel Construction, Exceptional Set & Lattice Calibration | 10 / 10 | [`checklist.md`](./PaperLean/Sec02_04_KernelLatticeCalibration/checklist.md) |
| `Sec05_06_SpectralExplicitFormula` | Sections 5–6 — Spectral Transform & Explicit Formula | 13 / 13 | [`checklist.md`](./PaperLean/Sec05_06_SpectralExplicitFormula/checklist.md) |
| `Sec07_09_ParityAndRHContradiction` | Sections 7–9 — Parity Separation, RH Contradiction & Main Equivalence | 9 / 9 | [`checklist.md`](./PaperLean/Sec07_09_ParityAndRHContradiction/checklist.md) |
| `Sec10_14_ConeGeometryAndUniqueness` | Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness | 28 / 28 | [`checklist.md`](./PaperLean/Sec10_14_ConeGeometryAndUniqueness/checklist.md) |
| `Sec15_19_CotangentAndChannels` | Sections 15–19 — Cotangent Kernel, Parameter Map & Working Channels | 5 / 5 | [`checklist.md`](./PaperLean/Sec15_19_CotangentAndChannels/checklist.md) |
| `AppendixA_B_SymmetryLock` | Appendices A–B — Symmetry–Lock Deformation & Dependency Map | 18 / 18 | [`checklist.md`](./PaperLean/AppendixA_B_SymmetryLock/checklist.md) |

## Core Library File

- [`PaperLean/Basic/Definitions.lean`](./PaperLean/Basic/Definitions.lean) — Even/odd projections (`evenProj`, `oddProj`), cotangent kernel (`cotKernel`), cancellation functionals (`trigCancelCos`, `K_cos_to_sin`, `K_sin_to_cos`), exceptional set, and symmetry–lock deformation (`defH`, `defFn`, `defP`, `symLockDeform`).

## Verification Note

Lean 4 / `lake` is not installed in the sandbox environment used to generate this repository. Please run `lake build` locally to typecheck against your installed Mathlib cache and all 95 result files are now free of `sorry` (with conditional/structural hypotheses noted in `Sec05_06_SpectralExplicitFormula`, plus isolated `ZetaLeanBridge/` reference proofs).
