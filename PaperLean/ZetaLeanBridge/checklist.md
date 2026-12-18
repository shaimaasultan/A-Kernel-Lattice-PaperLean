# ZetaLeanBridge Mapping Checklist

Maps the 9 zero-`sorry`, zero-`axiom` `ZetaLean` reference files in this folder to the
**7 remaining `sorry` scaffolds** in `../PaperLean/Sec05_06_SpectralExplicitFormula/`.

> **Important**: None of the 7 `PaperLean` scaffolds below have been marked proved yet.
> `PaperLean` remains at **88 / 95 proved (92.6%)** until each theorem is either ported
> to `v4.14.0` or the Mathlib toolchain is aligned with `ZetaLean`.

| `PaperLean` Result | Current Status | Bridge File(s) & Key Theorems | Integration Note |
| --- | --- | --- | --- |
| **Lemma 14** — Non-circularity of kernel construction | `sorry` scaffold | [`PaperKernel.lean`](PaperKernel.lean) (`core`, `companion`, `adjusted`), [`ZetaContour.lean`](ZetaContour.lean) (`tri`, `tri_laplace`, `tri_inversion`) | Not proved as a standalone meta-theorem; shows zero-independent construction. |
| **Corollary 5** — Non-circularity of kernel–zeta equivalence | `sorry` scaffold | [`ZetaExplicit.lean`](ZetaExplicit.lean) (`edge_subexp_iff_rh`) | Equivalence proved without assuming RH; not stated as a meta-theorem. |
| **Lemma 15** — `ξ'/ξ(s) = O(log(|t| + 3))` in vertical strips | `sorry` scaffold | [`ZetaLogDeriv.lean`](ZetaLogDeriv.lean) (`borel_caratheodory`, `landau`, `zeta_logDeriv_left`, `zeta_logDeriv_heights`), [`ZetaGrowth.lean`](ZetaGrowth.lean), [`ZetaZeros.lean`](ZetaZeros.lean) | Strongly reusable; needs Γ'/Γ Stirling term to lift `ζ'/ζ` to `ξ'/ξ` on `1/4 ≤ σ ≤ 3`. |
| **Lemma 16** — Rapid decay of `K_a(s)` | `sorry` scaffold | [`ZetaExplicit.lean`](ZetaExplicit.lean) (`weight_strip_bound`) | Gives `O(|t|⁻²)` for the triangular weight; arbitrary `N ≥ 1` still needs Schwartz decay of `Â_a` and a lower bound on `|ξ'/ξ|`. |
| **Lemma 17** — Constructive existence / removable singularities of `K_a(s)` | `sorry` scaffold | [`PaperKernel.lean`](PaperKernel.lean) (`quotient_obstruction`), [`ZetaResidue.lean`](ZetaResidue.lean) (`zetaE_analyticAt`, `zetaE_order`) | **Conflict with literal statement**: `quotient_obstruction` proves `K w = 0` and zero residue limit when `K = windowFourier A / xiSlope` is continuous at a zero `w` of `entireXi`. Reformulate before closing. |
| **Proposition 1** — Structure of even remainder `η_a(x)` | `sorry` scaffold | [`ZetaExplicit.lean`](ZetaExplicit.lean) (`explicit_formula`) | Uses a left-line integral remainder on `Re s = -1/2`, not the cosine series `∑ αₙ cos(2nax) + c₀ + c₁ cos(ax) + c₂ sin(ax) + Rₐ(x)`. |
| **Theorem 5** — Explicit formula for `A_a(x)` | `sorry` scaffold | [`ZetaExplicit.lean`](ZetaExplicit.lean) (`explicit_formula`), [`ZetaResidue.lean`](ZetaResidue.lean) (`rect_residue`), [`ZetaContour.lean`](ZetaContour.lean) (`prime_line`) | Directly usable for the triangular/Fejér-style weight once toolchain/Mathlib versions align. |
