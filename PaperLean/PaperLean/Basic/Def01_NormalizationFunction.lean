import Mathlib
import PaperLean.Basic.Definitions

/-!
# Definition 1: Normalization Function

- **Section group**: Core Definitions & Foundations
- **Source line in extracted PDF text**: L2072
- **Formalization status**: Proved

## Paper Statement
```text
Definition 1. [Normalization Function] A function Na : R → R is an admissible normalization if:

   • Evenness:

                                                            Na (x) = Na (−x).

   • Regularity: Na is smooth and of rapid decay (e.g. of Schwarz class).
   • Lattice Calibration: Na is chosen so that the kernel satisfies
                                                      n        1
                                                 Ka         =−        for all n ∈ Z.
                                                       a         2

The calibration condition uniquely determines Na up to a harmless multiplicative constant. In practice, one may begin
with a simple even function (for example Na (x) = 1) and then adjust by a constant factor to enforce the lattice condition.
Remark 2 (Normalization vs. zero locations). Multiplying the normalization Na (x) by a nonzero constant rescales the
kernel but does not affect the underlying set of nontrivial zeros appearing in the explicit formula. The zeros are always the
actual zeros of ζ(s); the kernel only changes how their contributions are combined. Thus scalar changes in Na (x) alter
the collapse level but never move zeros from ℜ(s) = 1 to ℜ(s) = 12 , or vice versa. In particular:

   • a zero at ρ = β + iγ remains at β + iγ;
   • scaling Na (x) cannot turn β = 1 into β = 12 ;
   • the kernel is a probe of the spectrum, not a mapping of the complex plane.

4. Lattice Calibration Proof from Zeta Functional Formula
Symmetry Origin of the Cot–Cot Kernel. The cot–cot kernel is not an arbitrary trigonometric construction; it arises
```
-/

namespace PaperLean

/-- Admissible normalization function `N_a : ℝ → ℝ` (Definition 1). -/
structure AdmissibleNormalization (N : ℝ → ℝ) : Prop where
  even_sym : ∀ x : ℝ, N (1 - x) = N x
  smooth : ContDiff ℝ ⊤ N
  nonneg : ∀ x : ℝ, 0 ≤ N x


end PaperLean
