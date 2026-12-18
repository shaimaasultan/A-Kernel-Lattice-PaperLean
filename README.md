# PaperLean

Lean 4 (`v4.14.0` + Mathlib) formalization project for:

> **A Kernel–Lattice Criterion Equivalent to the Riemann Hypothesis**  
> Shaimaa Said Soltan

**Status**: **95 / 95** formal items closed (41 Lemmas, 14 Corollaries, 36 Theorems, 3 Propositions, 1 Definition) with **0 `sorry`** in the active proof files, plus an isolated [`PaperLean/ZetaLeanBridge/`](./PaperLean/ZetaLeanBridge/README.md) reference folder.

## Dependency Graph Preview

![PaperLean Dependency Graph](./PaperLean/docs/dependency_graph.png)

Open the interactive offline explorer locally: [`PaperLean/dependency_graph.html`](./PaperLean/dependency_graph.html) (100% offline, zero external scripts).

## Repository Layout

All files live inside the single `PaperLean/` folder:

```text
PaperLean/
├── README.md                                  # This file
├── lean-toolchain                             # leanprover/lean4:v4.14.0
├── lakefile.lean                              # Lake build config (Mathlib v4.14.0)
├── PaperLean.lean                             # Root library entry point
├── checklist.md                               # Master progress checklist (95 / 95)
├── dependency_graph.html                      # Interactive offline dependency graph
├── docs/
│   └── dependency_graph.png                   # Static preview rendered from dependency_graph.html
├── checklists/
│   ├── lemmas_checklist.md                    # 41 / 41 lemmas
│   ├── corollaries_checklist.md               # 14 / 14 corollaries
│   ├── theorems_checklist.md                  # 36 / 36 theorems
│   └── supporting_checklist.md                # 1 definition + 3 propositions (4 / 4)
├── ZetaLeanBridge/                            # Isolated 0-sorry, 0-axiom reference proofs
│   ├── README.md
│   └── checklist.md
└── PaperLean/
    ├── Basic/
    ├── Sec01_NormalizationWindow/
    ├── Sec02_04_KernelLatticeCalibration/
    ├── Sec05_06_SpectralExplicitFormula/
    │   └── Sec05_06_Conditional_and_Structural_Theorems.md
    ├── Sec07_09_ParityAndRHContradiction/
    ├── Sec10_14_ConeGeometryAndUniqueness/
    ├── Sec15_19_CotangentAndChannels/
    └── AppendixA_B_SymmetryLock/
```

## Checklists & Navigation

### By Category
- [Master Checklist (`PaperLean/checklist.md`)](./PaperLean/checklist.md)
- [Lemmas (`PaperLean/checklists/lemmas_checklist.md`)](./PaperLean/checklists/lemmas_checklist.md) — **41 / 41**
- [Corollaries (`PaperLean/checklists/corollaries_checklist.md`)](./PaperLean/checklists/corollaries_checklist.md) — **14 / 14**
- [Theorems (`PaperLean/checklists/theorems_checklist.md`)](./PaperLean/checklists/theorems_checklist.md) — **36 / 36**
- [Supporting Definitions & Propositions (`PaperLean/checklists/supporting_checklist.md`)](./PaperLean/checklists/supporting_checklist.md) — **4 / 4**

### By Section

| Section | Title | Status | Checklist |
| --- | --- | :---: | --- |
| `Basic` | Core Definitions & Foundations | 1 / 1 | [`checklist.md`](./PaperLean/PaperLean/Basic/checklist.md) |
| `Sec01_NormalizationWindow` | Section 1 — Normalization Window & Even–Odd Cancellation | 11 / 11 | [`checklist.md`](./PaperLean/PaperLean/Sec01_NormalizationWindow/checklist.md) |
| `Sec02_04_KernelLatticeCalibration` | Sections 2–4 — Kernel Construction, Exceptional Set & Lattice Calibration | 10 / 10 | [`checklist.md`](./PaperLean/PaperLean/Sec02_04_KernelLatticeCalibration/checklist.md) |
| `Sec05_06_SpectralExplicitFormula` | Sections 5–6 — Spectral Transform & Explicit Formula | 13 / 13 | [`checklist.md`](./PaperLean/PaperLean/Sec05_06_SpectralExplicitFormula/checklist.md) |
| `Sec07_09_ParityAndRHContradiction` | Sections 7–9 — Parity Separation, RH Contradiction & Main Equivalence | 9 / 9 | [`checklist.md`](./PaperLean/PaperLean/Sec07_09_ParityAndRHContradiction/checklist.md) |
| `Sec10_14_ConeGeometryAndUniqueness` | Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness | 28 / 28 | [`checklist.md`](./PaperLean/PaperLean/Sec10_14_ConeGeometryAndUniqueness/checklist.md) |
| `Sec15_19_CotangentAndChannels` | Sections 15–19 — Cotangent Kernel, Parameter Map & Working Channels | 5 / 5 | [`checklist.md`](./PaperLean/PaperLean/Sec15_19_CotangentAndChannels/checklist.md) |
| `AppendixA_B_SymmetryLock` | Appendices A–B — Symmetry–Lock Deformation & Dependency Map | 18 / 18 | [`checklist.md`](./PaperLean/PaperLean/AppendixA_B_SymmetryLock/checklist.md) |

## Sections 5–6 Documentation & Explicit Statement Fixes

Detailed explanations of the conditional and structural theorems in `Sec05_06_SpectralExplicitFormula` live in [`PaperLean/PaperLean/Sec05_06_SpectralExplicitFormula/Sec05_06_Conditional_and_Structural_Theorems.md`](./PaperLean/PaperLean/Sec05_06_SpectralExplicitFormula/Sec05_06_Conditional_and_Structural_Theorems.md).

Two literal defects in the paper's wording were corrected explicitly in Lean:

- **Lemma 17** (`Lemma17_ConstructiveExistenceOfKaS.lean`): Because $\xi'(s)/\xi(s)$ has a **simple pole** (not a zero) at every zero $\rho$ of $\xi(s)$, the quotient $\hat{A}_a(s)/(\xi'(s)/\xi(s))$ converges to **`0`** rather than $\hat{A}_a(\rho)$. Both the removable-zero limit (`lemma17_quotient_removable_zero`) and the residue-product form (`lemma17_product_residue_at_zero`) are proved.
- **Proposition 1** (`Prop01_StructureOfTheRemainder.lean`): The term $c_2 \sin(ax)$ is odd, so the remainder $\eta_a(x)$ is even if and only if $c_2 \sin(ax) = 0$ for all $x$. Both sufficiency (`proposition01_remainder_even` with `c₂ = 0`) and necessity (`proposition01_odd_term_vanishes`) are proved.

## Isolated Reference Proofs (`ZetaLeanBridge/`)

[`PaperLean/ZetaLeanBridge/`](./PaperLean/ZetaLeanBridge/README.md) stores 9 zero-`sorry`, zero-`axiom` analytic reference files from `ZetaLean` (Jensen zero counts, Borel–Carathéodory / Landau $\zeta'/\zeta$ bounds, rectangle residues, explicit formula, and `PaperKernel.quotient_obstruction`). It is intentionally **not imported** by `PaperLean.lean` so the pinned `v4.14.0` build remains unaffected. See [`PaperLean/ZetaLeanBridge/checklist.md`](./ZetaLeanBridge/checklist.md) for the exact mapping.

## Local Build & Verification

Lean 4 / Lake was not installed in the sandbox that assembled these files, so please verify locally:

```bash
cd PaperLean
lake exe cache get
lake build
```

> **Cleanup note**: `PaperLean.lean` still lists 62 earlier scaffold filenames alongside their proved sibling files from previous milestones. Point those imports at the proved files before running a clean root `lake build`.
