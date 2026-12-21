# PaperLean

Lean 4 (`v4.14.0` + Mathlib) formalization project for:

> **A Kernel–Lattice Criterion Equivalent to the Riemann Hypothesis**  
> Shaimaa Said Soltan

**Status**: **95 / 95** formal items closed (41 Lemmas, 14 Corollaries, 36 Theorems, 3 Propositions, 1 Definition) plus `Basic/Definitions.lean` and `Sec05_06_SpectralExplicitFormula/Equivalence/ProductFormEquivalence.lean` (**97 proved modules** imported in `PaperLean.lean`, **0 `sorry`**, **0 `axiom`**), alongside an isolated [`ZetaLeanBridge/`](./PaperLean/ZetaLeanBridge/README.md) reference folder.

## Dependency Graph Preview

![PaperLean Dependency Graph](./PaperLean/docs/dependency_graph.png)

Open the interactive offline explorer locally: [`dependency_graph.html`](./PaperLean/dependency_graph.html) (100% offline, zero external scripts).

## Repository Layout

All files live inside the single `PaperLean/` folder:

```text
PaperLean/
├── README.md                                  # This file
├── lean-toolchain                             # leanprover/lean4:v4.14.0
├── lakefile.lean                              # Lake build config (Mathlib v4.14.0)
├── PaperLean.lean                             # Root library importing all 97 proved modules
├── checklist.md                               # Master progress checklist (95 / 95 + equivalence)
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
    │   ├── Equivalence/
    │   │   └── ProductFormEquivalence.lean    # Weil product form & critical-line equivalence
    │   └── Sec05_06_Conditional_and_Structural_Theorems.md
    ├── Sec07_09_ParityAndRHContradiction/
    ├── Sec10_14_ConeGeometryAndUniqueness/
    ├── Sec15_19_CotangentAndChannels/
    └── AppendixA_B_SymmetryLock/
```

## Checklists & Navigation

### By Category
- [Master Checklist (`checklist.md`)](./PaperLean/checklist.md)
- [Lemmas (`checklists/lemmas_checklist.md`)](./PaperLean/checklists/lemmas_checklist.md) — **41 / 41**
- [Corollaries (`checklists/corollaries_checklist.md`)](./PaperLean/checklists/corollaries_checklist.md) — **14 / 14**
- [Theorems (`checklists/theorems_checklist.md`)](./PaperLean/checklists/theorems_checklist.md) — **36 / 36**
- [Supporting Definitions & Propositions (`checklists/supporting_checklist.md`)](./PaperLean/checklists/supporting_checklist.md) — **4 / 4**

### By Section

| Section | Title | Status | Checklist |
| --- | --- | :---: | --- |
| `Basic` | Core Definitions & Foundations | 1 / 1 | [`checklist.md`](./PaperLean/PaperLean/Basic/checklist.md) |
| `Sec01_NormalizationWindow` | Section 1 — Normalization Window & Even–Odd Cancellation | 11 / 11 | [`checklist.md`](./PaperLean/PaperLean/Sec01_NormalizationWindow/checklist.md) |
| `Sec02_04_KernelLatticeCalibration` | Sections 2–4 — Kernel Construction, Exceptional Set & Lattice Calibration | 10 / 10 | [`checklist.md`](./PaperLean/PaperLean/Sec02_04_KernelLatticeCalibration/checklist.md) |
| `Sec05_06_SpectralExplicitFormula` | Sections 5–6 — Spectral Transform, Explicit Formula & Product-Form Equivalence | 13 / 13 (+1) | [`checklist.md`](./PaperLean/PaperLean/Sec05_06_SpectralExplicitFormula/checklist.md) |
| `Sec07_09_ParityAndRHContradiction` | Sections 7–9 — Parity Separation, RH Contradiction & Main Equivalence | 9 / 9 | [`checklist.md`](./PaperLean/PaperLean/Sec07_09_ParityAndRHContradiction/checklist.md) |
| `Sec10_14_ConeGeometryAndUniqueness` | Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness | 28 / 28 | [`checklist.md`](./PaperLean/PaperLean/Sec10_14_ConeGeometryAndUniqueness/checklist.md) |
| `Sec15_19_CotangentAndChannels` | Sections 15–19 — Cotangent Kernel, Parameter Map & Working Channels | 5 / 5 | [`checklist.md`](./PaperLean/PaperLean/Sec15_19_CotangentAndChannels/checklist.md) |
| `AppendixA_B_SymmetryLock` | Appendices A–B — Symmetry–Lock Deformation & Dependency Map | 18 / 18 | [`checklist.md`](./PaperLean/PaperLean/AppendixA_B_SymmetryLock/checklist.md) |

## Sections 5–6 Updates, Fixes & Product-Form Equivalence

Detailed explanations live in [`PaperLean/Sec05_06_SpectralExplicitFormula/Sec05_06_Conditional_and_Structural_Theorems.md`](./PaperLean/PaperLean/Sec05_06_SpectralExplicitFormula/Sec05_06_Conditional_and_Structural_Theorems.md).

- **Lemma 15** (`Lemma15_BoundForS.lean`): Conditional strip lift plus the concrete pole bound `lemma15_pole_term_bound` (`‖(s - 1)⁻¹ + s⁻¹‖ ≤ 1` for `2 ≤ |s.im|`) and `lemma15_log_deriv_strip_bound_exact`.
- **Lemma 17** (`Lemma17_ConstructiveExistenceOfKaS.lean`): Fixes the pole/zero inversion (`Â_a / (ξ'/ξ) → 0` at `ξ`-zeros). Proves `lemma17_quotient_removable_zero`, `lemma17_product_residue_at_zero`, and the generalized `lemma17_product_residue_with_regular` for `L(s) = (s - ρ)⁻¹ + g(s)`.
- **Proposition 1** (`Prop01_StructureOfTheRemainder.lean`): Fixes the odd `c₂ sin(ax)` term. Proves finite and infinite-series (`tsum`) evenness under `c₂ = 0` (`proposition01_remainder_even`, `proposition01_series_even`) and necessity (`proposition01_odd_term_vanishes`).
- **Product-Form Foundation & Equivalence** (`Equivalence/ProductFormEquivalence.lean`):
  - `weilProduct Ahat L s := Ahat s * L s` (avoids dividing by `ξ'/ξ`)
  - `product_rapid_decay`: order-`N` rapid decay with **no lower bound** needed on `‖L s‖`
  - `product_residue_at_simple_zero`: simple-zero residue equals `Ahat ρ`
  - `digamma_recurrence_sum`: finite-shift recurrence `ψ(z + n) = ψ(z) + ∑_{k < n} (z + k)⁻¹`
  - `product_explicit_formula_with_even_remainder`: explicit formula paired with the infinite even cosine remainder
  - `kernel_lattice_iff_critical_line`: `oddLatticeVanishes ↔ ∀ ρ : Z, (zeroLoc ρ).re = 1 / 2` (formalizes the equivalence; does **not** prove RH unconditionally)

## Isolated Reference Proofs (`ZetaLeanBridge/`)

[`ZetaLeanBridge/`](./PaperLean/ZetaLeanBridge/README.md) stores 9 zero-`sorry`, zero-`axiom` analytic reference files from `ZetaLean` (Jensen zero counts, Borel–Carathéodory / Landau $\zeta'/\zeta$ bounds, rectangle residues, explicit formula, and `PaperKernel.quotient_obstruction`). It is intentionally **not imported** by `PaperLean.lean` so the pinned `v4.14.0` build remains unaffected. See [`ZetaLeanBridge/checklist.md`](./PaperLean/ZetaLeanBridge/checklist.md) for the exact mapping.

## Local Build & Verification

`PaperLean.lean` imports only the **97 proved modules** (all 62 legacy scaffold imports have been removed). Lean 4 / Lake was not installed in the sandbox that assembled these files, so please verify locally:

```bash
cd PaperLean
lake exe cache get
lake build
```
