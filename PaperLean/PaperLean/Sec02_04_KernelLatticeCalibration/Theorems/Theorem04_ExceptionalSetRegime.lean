import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec02_04_KernelLatticeCalibration.Lemmas.Lemma08_ExceptionalSetExclusion
import PaperLean.Sec02_04_KernelLatticeCalibration.Theorems.Theorem02_ParityEquivalence

/-!
# Theorem 4: Exceptional Set and Parity–Equivalence Regime

- **Section group**: Sections 2–4 — Kernel Construction, Exceptional Set & Lattice Calibration
- **Source line in extracted PDF text**: L2029
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Theorem 4 (Exceptional set and parity–equivalence regime). Outside the countable
exceptional set E = E_pole ∪ E_trig, the Parity Equivalence Theorem applies:
for an even zero-sum Z, evenness of A = η + Z, evenness of η, and identical
vanishing of oddProj η are all equivalent.
```
-/

namespace PaperLean

/-- Theorem 4: Combines countability of the exceptional set `E_pole ∪ E_trig`
with the parity equivalence regime for any admissible `a > 0` with `a ∉ E_pole ∪ E_trig`. -/
theorem theorem04_exceptional_set_regime
    (a : ℝ) (_ha_pos : 0 < a) (_ha_adm : a ∉ E_pole ∪ E_trig)
    (A η Z : ℝ → ℝ)
    (hdecomp : ∀ x : ℝ, A x = η x + Z x)
    (hZ_even : ∀ x : ℝ, Z (1 - x) = Z x) :
    (E_pole ∪ E_trig).Countable ∧
    (((∀ x : ℝ, A (1 - x) = A x) ↔ (∀ x : ℝ, η (1 - x) = η x)) ∧
     ((∀ x : ℝ, η (1 - x) = η x) ↔ (∀ x : ℝ, oddProj η x = 0))) := by
  exact ⟨lemma08_exceptional_set_countable,
         theorem02_parity_equivalence A η Z hdecomp hZ_even⟩

end PaperLean
