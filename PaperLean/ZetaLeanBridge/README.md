# ZetaLeanBridge — Isolated Reference Proofs from `ZetaLean`

This folder stores the 9 core analytic Lean 4 files copied from the user's `ZetaLean`
collection (Google Drive folder `lean`), isolated **outside** `PaperLean.lean` so they
do not break `PaperLean`'s pinned `leanprover/lean4:v4.14.0` / Mathlib `v4.14.0` build.

## Audit Summary

- All 9 included `.lean` files have **0 `sorry`** and **0 `axiom`** declarations.
- **Why isolated**: `ZetaLean` imports newer Mathlib modules that may not exist in
  Mathlib `v4.14.0`, including:
  - `Mathlib.Analysis.Complex.JensenFormula` (`ZetaZeros.lean`)
  - `Mathlib.Analysis.SpecialFunctions.JapaneseBracket` (`ZetaExplicit.lean`)
- **Upstream local imports needed for standalone compilation**: If compiling
  `ZetaLeanBridge/` as its own Lake project, also copy these local `ZetaLean` files
  from your Drive `lean` folder:
  - `ArithmeticGrowth.lean` (imported by `AnalyticInputs.lean`, `ZetaContour.lean`)
  - `FullPowers.lean` (imported by `ZetaExplicit.lean`)
  - `ZetaHigher.lean` (imported by `ZetaFinal.lean`)
  - `ZetaLean.lean` (imported by `PaperKernel.lean`)

## Included Files

1. `AnalyticInputs.lean` (191 lines) — zero-region bounds, multiplicities, `zeta_lower_bound`, `contour_of_inputs`.
2. `ZetaGrowth.lean` (412 lines) — trapezoid-rule continuation & polynomial bound `zeta_growth_strip`.
3. `ZetaZeros.lean` (418 lines) — Jensen formula local zero count (`zero_count`, `band_bound`, `mass`).
4. `ZetaLogDeriv.lean` (771 lines) — `borel_caratheodory`, `landau`, `zeta_logDeriv_left`, `zeta_logDeriv_heights`.
5. `ZetaResidue.lean` (548 lines) — rectangle residue theorem `rect_residue`, entire extension `zetaE_analyticAt`, `weight_differentiable`.
6. `ZetaContour.lean` (394 lines) — triangular-window transform (`tri`, `tri_laplace`, `tri_inversion`, `prime_line`).
7. `ZetaExplicit.lean` (528 lines) — `logDeriv_right_bound`, `weight_strip_bound`, `horiz_tendsto`, `explicit_formula`, `edge_subexp_iff_rh`.
8. `PaperKernel.lean` (198 lines) — cotangent/kernel core (`core`, `companion`, `adjusted`), plus `quotient_obstruction`.
9. `ZetaFinal.lean` (41 lines) — top-level equivalences `rh_of_edge`, `edge_exists_iff_rh`, `primeOnly_exists_iff_rh`.

See [`checklist.md`](checklist.md) for the mapping to the 7 remaining `sorry` scaffolds
in `PaperLean/Sec05_06_SpectralExplicitFormula/`.
