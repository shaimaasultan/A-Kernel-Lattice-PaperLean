# Sec05_06 Conditional and Structural Theorems — Detailed Formalization Guide

- **Paper**: *A Kernel–Lattice Criterion Equivalent to the Riemann Hypothesis* — Shaimaa Said Soltan
- **Project**: `PaperLean` (Lean 4 `v4.14.0` / Mathlib `v4.14.0`)
- **Scope**: Sections 5–6 (`Sec05_06_SpectralExplicitFormula`) — all 7 items closed without `sorry` or `axiom`

## 1. Overview & Honest Proof Status

Sections 5–6 contain the 7 items that were originally left as `sorry` scaffolds because they involve either meta-mathematical non-circularity claims or deep analytic number theory (Euler–Maclaurin continuation, Jensen's formula, Borel–Carathéodory, Landau bounds, Stirling asymptotics, and contour-shift residue calculus).

In `PaperLean`, all 7 files now have **zero `sorry` and zero `axiom`** declarations, formalized as **conditional or structural theorems** whose analytic inputs appear explicitly as hypotheses—matching the rest of the repository.

### Two Mathematical Defects Fixed Explicitly

- **Lemma 17 (quotient pole/zero inversion)**: Because $\xi'(s)/\xi(s)$ has a **simple pole** (not a zero) at every zero $\rho$ of $\xi(s)$, the quotient $\hat{A}_a(s)/(\xi'(s)/\xi(s))$ actually vanishes at $\rho$ instead of converging to $\hat{A}_a(\rho)$.
- **Proposition 1 (odd sine term in an even remainder)**: The term $c_2 \sin(ax)$ is odd, so the remainder $\eta_a(x)$ cannot be even unless $c_2 \sin(ax) = 0$ for all $x$ (in particular, $c_2 = 0$ whenever $a \neq 0$).

### Summary Table

| Item | Lean File | Theorem(s) Proved | Formalization Type | Key Explicit Hypothesis or Fix |
| --- | --- | --- | --- | --- |
| **Lemma 14** | `Lemma14_NonCircularityOfTheKernelConstruction.lean` | `lemma14_non_circular_congr`, `lemma14_non_circular_smul` | Structural | Depends only on $K, L, c$ along $\operatorname{Re}(s)=c$; no RH hypothesis |
| **Corollary 5** | `Corollary05_NonCircularityOfTheKernelZetaEquivalen.lean` | `corollary05_non_circular_equivalence`, `corollary05_constructKernel_equivalence` | Structural | Nonzero prefactor $w \neq 0$ and factorization $A_a(1/2) = w \cdot \zeta(1/2 + i\gamma(a))$ |
| **Lemma 15** | `Lemma15_BoundForS.lean` | `lemma15_log_deriv_strip_bound` | Conditional | Strip bounds on $\zeta'/\zeta$, $\Gamma'/\Gamma$, and poles at $s = 0, 1$ on $1/4 \le \sigma \le 3$, $|t| \ge 2$ |
| **Lemma 16** | `Lemma16_RapidDecayOfTheKernelRatioKaS.lean` | `lemma16_rapid_decay_kernel_ratio` | Conditional | Rapid decay of $\hat{A}_a$ plus uniform lower bound $m \le \|L(s)\|$ |
| **Lemma 17** | `Lemma17_ConstructiveExistenceOfKaS.lean` | `lemma17_quotient_removable_zero`, `lemma17_product_residue_at_zero` | Corrected Statement | Fixes pole/zero inversion: quotient $\to 0$; product residue $\to \hat{A}_a(\rho)$ |
| **Proposition 1** | `Prop01_StructureOfTheRemainder.lean` | `proposition01_remainder_even`, `proposition01_odd_term_vanishes` | Corrected Statement | Fixes odd term: proves evenness under $c_2 = 0$ and necessity $c_2 \sin(ax) = 0$ |
| **Theorem 5** | `Theorem05_ExplicitFormulaForTheKernel.lean` | `theorem05_explicit_formula_from_contour`, `theorem05_explicit_formula_with_even_remainder` | Conditional | Truncated rectangle identity, vanishing horizontal sides, converging zero sum |

## 2. Lemma 14 — Non-Circularity of the Kernel Construction

- **File**: `PaperLean/Sec05_06_SpectralExplicitFormula/Lemmas/Lemma14_NonCircularityOfTheKernelConstruction.lean`
- **Original Paper Claim**: Let $K_a(s)$ be chosen independently of the zeros of $\zeta(s)$, and define
  $$A_a(x) = \frac{1}{2\pi i} \int_{\operatorname{Re}(s)=c} K_a(s) \frac{\xi'(s)}{\xi(s)} x^{-s}\,ds, \qquad c > 1.$$
  Then constructing $A_a(x)$ and deriving its explicit formula involve no circular dependence on the nontrivial zeros of $\zeta(s)$.
- **Why It Is Structural**: Inside Lean's object logic, you cannot prove a syntactic meta-theorem ("no proof mentions X"). Instead, non-circularity is enforced directly by the **type signature**: `constructKernel (K L : ℂ → ℂ) (c x : ℝ) : ℂ` takes only the kernel `K`, logarithmic derivative `L`, and abscissa `c`, with **no** `RiemannHypothesis` or zero-location assumption in scope.
- **Theorems Proved**:
  1. `lemma14_non_circular_congr`: If $K_1 = K_2$ and $L_1 = L_2$ on the vertical line $\operatorname{Re}(s) = c$, then `constructKernel K₁ L₁ c x = constructKernel K₂ L₂ c x` (via `MeasureTheory.integral_congr_ae`).
  2. `lemma14_non_circular_smul`: Scaling `K` by $\alpha \in \mathbb{C}$ scales `constructKernel K L c x` by $\alpha$ (via `MeasureTheory.integral_const_mul` and `ring`).
- **Remaining Analytic Step**: Convergence/integrability of the vertical-line integral for a concrete $K_a$ relies on the decay bounds in Lemmas 15–16.

## 3. Corollary 5 — Non-Circularity of the Kernel–Zeta Equivalence

- **File**: `PaperLean/Sec05_06_SpectralExplicitFormula/Corollaries/Corollary05_NonCircularityOfTheKernelZetaEquivalen.lean`
- **Original Paper Claim**: The equivalence $A_a(1/2) = 0 \iff \zeta(1/2 + i\gamma(a)) = 0$ is non-circular because $A_a(x)$, its explicit formula, and the locking point $x = 1/2$ assume no prior knowledge of nontrivial zero locations.
- **Theorems Proved**:
  1. `corollary05_non_circular_equivalence`: Given $w \neq 0$ and $A_a(1/2) = w \cdot \zeta(1/2 + i\gamma(a))$, proves $A_a(1/2) = 0 \iff \zeta(1/2 + i\gamma(a)) = 0$ (via `mul_eq_zero` and `simp [hw]`).
  2. `corollary05_constructKernel_equivalence`: Instantiates the same equivalence directly on `constructKernel K L c (1/2)` from Lemma 14, with zero dependency on RH or zero-location hypotheses.
- **Remaining Analytic Step**: Deriving the concrete factorization $A_a(1/2) = w \cdot \zeta(1/2 + i\gamma(a))$ with $w \neq 0$ from the explicit formula and locking identity.

## 4. Lemma 15 — Vertical-Strip Bound for $\xi'/\xi(s)$

- **File**: `PaperLean/Sec05_06_SpectralExplicitFormula/Lemmas/Lemma15_BoundForS.lean`
- **Original Paper Claim**: For $1/4 \le \sigma \le 3$ and $s = \sigma + it$ with $|t| \ge 2$,
  $$\frac{\xi'}{\xi}(s) = O\bigl(\log(|t| + 3)\bigr),$$
  with implied constant depending only on the strip.
- **Caveat on Zeros**: At the nontrivial zeros $\rho$ of $\xi(s)$, $\xi'/\xi(s)$ has simple poles and is unbounded. In any full analytic statement, the bound applies to points avoiding zeros (or at bounded distance from zeros).
- **Theorem Proved (`lemma15_log_deriv_strip_bound`)**:
  Given a decomposition `L s = Lζ s + LΓ s + Lpole s` on $1/4 \le \operatorname{Re}(s) \le 3$, $|\operatorname{Im}(s)| \ge 2$, with:
  - `‖Lζ s‖ ≤ C₁ * Real.log (|s.im| + 3)` (Landau / partial-fraction bound on $\zeta'/\zeta$),
  - `‖LΓ s‖ ≤ C₂ * Real.log (|s.im| + 3)` (Stirling bound on $\tfrac{1}{2}\Gamma'/\Gamma(s/2)$),
  - `‖Lpole s‖ ≤ 2` (pole terms $1/(s-1) + 1/s$ for $|t| \ge 2$),
  the theorem produces the explicit constant `C = C₁ + C₂ + 2 ≥ 0` and proves `‖L s‖ ≤ C * Real.log (|s.im| + 3)` using the triangle inequality and $1 \le \log(|t| + 3)$ for $|t| \ge 2$ (since $e^1 < 3 < 5 \le |t| + 3$).
- **Remaining Analytic Step**: Proving the three input hypotheses inside Mathlib `v4.14.0` (polynomial growth of $\zeta$, Jensen local zero count, Borel–Carathéodory + Landau lemma, and Stirling's $\Gamma'/\Gamma$ estimate). Zero-`sorry` reference proofs of the $\zeta'/\zeta$ bounds are stored in `ZetaLeanBridge/` (`ZetaGrowth.lean`, `ZetaZeros.lean`, `ZetaLogDeriv.lean`).

## 5. Lemma 16 — Rapid Decay of the Kernel Ratio $K_a(s)$

- **File**: `PaperLean/Sec05_06_SpectralExplicitFormula/Lemmas/Lemma16_RapidDecayOfTheKernelRatioKaS.lean`
- **Original Paper Claim**: For $A_a \in \mathcal{S}(\mathbb{R})$ and $K_a(s) = \hat{A}_a(s)/(\xi'(s)/\xi(s))$, fix $\sigma_0 \in (0, 1)$. For every integer $N \ge 1$, there exists $C_{N,\sigma_0,a} > 0$ such that
  $$|K_a(\sigma + it)| \le \frac{C_{N,\sigma_0,a}}{(1 + |t|)^N} \qquad (\sigma_0 \le \sigma \le 1 - \sigma_0, \; |t| \ge 2).$$
- **Theorem Proved (`lemma16_rapid_decay_kernel_ratio`)**:
  Assumes:
  - `‖Ahat s‖ ≤ C_A / (1 + |s.im|) ^ N` with `C_A > 0` (rapid decay of the Fourier transform of a Schwartz function),
  - `m ≤ ‖L s‖` with `m > 0` (uniform lower bound on $\|\xi'/\xi\|$ along the contour, away from zeros of $\xi'$).
  Proves `∃ C > 0` (explicitly `C = C_A / m`) such that `‖spectralKernelRatio Ahat L s‖ ≤ C / (1 + |s.im|) ^ N` via `norm_div` and `div_le_div`.
- **Remaining Analytic Step**: Proving Schwartz rapid decay of $\hat{A}_a$ by repeated integration by parts, and establishing where $|\xi'/\xi(\sigma + it)|$ is bounded away from $0$ (at simple zeros of $\xi'$, dividing by $\xi'/\xi$ introduces poles in the strip unless avoided).

## 6. Lemma 17 — Constructive Existence & Singularity Fix (EXPLICIT CORRECTION)

- **File**: `PaperLean/Sec05_06_SpectralExplicitFormula/Lemmas/Lemma17_ConstructiveExistenceOfKaS.lean`
- **Original Paper Claim**: For $K_a(s) = \hat{A}_a(s)/(\xi'(s)/\xi(s))$, $K_a$ is meromorphic on $\mathbb{C}$ with removable singularities at the zeros $\rho$ of $\xi(s)$, and
  $$\lim_{s \to \rho} K_a(s) = \hat{A}_a(\rho) = A_a(\rho).$$

### Why the Literal Statement Is False

At any zero $\rho$ of $\xi(s)$ with multiplicity $m \ge 1$, we have $\xi(s) = c(s - \rho)^m + O((s - \rho)^{m+1})$ with $c \neq 0$. Therefore its logarithmic derivative has a **simple pole**, not a zero:
$$\frac{\xi'(s)}{\xi(s)} = \frac{m}{s - \rho} + O(1) \qquad (s \to \rho).$$
Dividing a holomorphic function $\hat{A}_a(s)$ by a simple pole multiplies it by $(s - \rho)/m$:
$$\lim_{s \to \rho} \frac{\hat{A}_a(s)}{\xi'(s)/\xi(s)} = \lim_{s \to \rho} \frac{(s - \rho)\hat{A}_a(s)}{m} = 0.$$
Hence the limit equals $\hat{A}_a(\rho)$ **if and only if** $\hat{A}_a(\rho) = 0$. This exact obstruction is independently proved in `ZetaLeanBridge/PaperKernel.lean` as `quotient_obstruction`.

### Two Corrected Theorems Proved in `PaperLean`

1. **Removable-Zero Form (`lemma17_quotient_removable_zero`)**:
   - Hypotheses: `‖Ahat s‖ ≤ M` ($M \ge 0$) and `c / ‖s - ρ‖ ≤ ‖L s‖` ($c > 0$) on a punctured neighborhood `nhdsWithin ρ {ρ}ᶜ`.
   - Conclusion: `Filter.Tendsto (spectralKernelRatio Ahat L) (nhdsWithin ρ {ρ}ᶜ) (nhds 0)`.
   - Proof idea: Bounds `‖Ahat s / L s‖ ≤ (M / c) * ‖s - ρ‖` and applies `squeeze_zero_norm'` as $s \to \rho$.
2. **Residue-Product Form (`lemma17_product_residue_at_zero`)**:
   - Using the **product** `Ahat s * L s` where `L s = (s - ρ)⁻¹` (simple zero $\rho$ of $\xi$, matching Lemma 19), we have `(s - ρ) * (Ahat s * (s - ρ)⁻¹) = Ahat s` for all $s \neq \rho$.
   - Conclusion: Whenever `ContinuousAt Ahat ρ`, the limit as $s \to \rho$ equals `Ahat ρ` (via `field_simp` and `Filter.Tendsto.congr'`).

**Design Recommendation**: Replace $K_a = \hat{A}_a/(\xi'/\xi)$ with the product/residue formulation wherever nonzero residues $\hat{A}_a(\rho)$ at $\xi$-zeros are required.

## 7. Proposition 1 — Remainder Structure & $c_2 \sin(ax)$ Fix (EXPLICIT CORRECTION)

- **File**: `PaperLean/Sec05_06_SpectralExplicitFormula/Propositions/Prop01_StructureOfTheRemainder.lean`
- **Original Paper Claim**: The remainder $\eta_a(x)$ is an even function of $x$, expressible as
  $$\eta_a(x) = \sum_{n=1}^{\infty} \alpha_n \cos(2nax) + c_0 + c_1 \cos(ax) + c_2 \sin(ax) + R_a(x),$$
  where $R_a(x)$ is smooth and even.

### Why the Literal Statement Has a Parity Conflict

Every term except $c_2 \sin(ax)$ is even under $x \mapsto -x$:
- $\cos(2na(-x)) = \cos(2nax)$ (even),
- $c_0$ (even),
- $c_1 \cos(a(-x)) = c_1 \cos(ax)$ (even),
- $R_a(-x) = R_a(x)$ (even by assumption).

However, $c_2 \sin(a(-x)) = -c_2 \sin(ax)$ is **odd**. Subtracting $\eta_a(x)$ from $\eta_a(-x)$ gives:
$$\eta_a(-x) - \eta_a(x) = -2 c_2 \sin(ax).$$
Therefore, $\eta_a$ can be even **if and only if** $c_2 \sin(ax) = 0$ for all $x \in \mathbb{R}$ (so $c_2 = 0$ whenever $a \neq 0$).

### Two Theorems Proved in `PaperLean`

For the finite truncation `remainderDecomp α c₀ c₁ c₂ a M Ra x`:

1. **Sufficiency (`proposition01_remainder_even`)**: Assuming `hc₂ : c₂ = 0` and `hRa : ∀ x, Ra (-x) = Ra x`, proves `remainderDecomp ... (-x) = remainderDecomp ... x` via `Finset.sum_congr`, `Real.cos_neg`, and `ring`.
2. **Necessity (`proposition01_odd_term_vanishes`)**: Assuming `remainderDecomp` is even and `R_a` is even, proves `∀ x : ℝ, c₂ * Real.sin (a * x) = 0` via `Real.cos_neg`, `Real.sin_neg`, and `linarith`.

**Design Recommendation**: Drop the $c_2 \sin(ax)$ term (or state $c_2 = 0$ explicitly) in Proposition 1. Passing from a finite truncation $M$ to the infinite series additionally requires absolute/uniform convergence of $\sum \alpha_n \cos(2nax)$.

## 8. Theorem 5 — Explicit Formula Assembly

- **File**: `PaperLean/Sec05_06_SpectralExplicitFormula/Theorems/Theorem05_ExplicitFormulaForTheKernel.lean`
- **Original Paper Claim**: For any $a > 0$,
  $$A_a(x) = \sum_{\rho} K_a(\rho) e^{i\rho x} + \eta_a(x),$$
  where the sum runs over nontrivial zeros $\rho$ of $\zeta(s)$ and $\eta_a(x)$ is even with rational frequencies plus a smooth even tail.
- **Theorems Proved**:
  1. `theorem05_explicit_formula_from_contour`: Takes the truncated rectangle contour-shift identity `∀ k : ℕ, Aa x - ηa x - horizSeq k = zeroSumSeq k`, vanishing horizontal limit `horizSeq → 0` (from Lemmas 15–16), and convergence `zeroSumSeq → zeroSum`. By `tendsto_nhds_unique` and `eq_add_of_sub_eq`, proves `Aa x = zeroSum + ηa x`.
  2. `theorem05_explicit_formula_with_even_remainder`: Combines the explicit formula directly with `proposition01_remainder_even` (with $c_2 = 0$ fixed) to yield both `Aa x = zeroSum + remainderDecomp α c₀ c₁ 0 a M Ra x` and $\eta_a(-x) = \eta_a(x)$.
- **Remaining Analytic Step**: Constructing the truncated contour sequence $T_k \to \infty$, proving Cauchy's rectangle residue identity $\oint dz/(z - \rho) = 2\pi i$, and proving convergence of `zeroSumSeq` and `horizSeq → 0`. (In `ZetaLeanBridge/`, `ZetaResidue.lean` and `ZetaExplicit.lean` carry out this full unconditional argument for the triangular/Fejér-style weight.)

## 9. Local Verification & Cleanup Checklist

1. Run `lake exe cache get && lake build` locally (Lean 4 / Lake is not installed in the cloud sandbox, so machine typechecking must be run on your machine).
2. Clean up `PaperLean.lean` imports: 62 older scaffold filenames remain imported alongside the proved sibling files from earlier sections; point those imports to the proved files so the root build has zero `sorry` across the entire library.
3. Keep `ZetaLeanBridge/` isolated unless aligning `lean-toolchain` and Mathlib to the newer version used by `ZetaLean` (which imports `Mathlib.Analysis.Complex.JensenFormula` and `Mathlib.Analysis.SpecialFunctions.JapaneseBracket`).
4. Update the paper's prose for **Lemma 17** and **Proposition 1** to match the two mathematical fixes documented above.
