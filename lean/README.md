# Antipodal Hatano-Nelson Ring - Lean 4 Formalization

This Lean 4 + Mathlib (`v4.36.0`) formalization verifies the Chebyshev secular identities, reciprocal-polynomial strict convexity, real-axis impurity blockade, angular lobe threshold ordering, zero-endpoint derivative formulas, and concrete `M = 3` witnesses for the two-antipodal-impurity periodic Hatano-Nelson ring.

## Module Structure

- `AntipodalHatanoNelson/Defs.lean`: Self-contained definitions of `chebT`, `chebU`, `chebEO`, `chebE`, `chebO`, `chebP`, `angularH`, and `polyProd`.
- `AntipodalHatanoNelson/ChebyshevSecular.lean` (6 public theorems):
  - `cheb_pell`: Pell identity `T_M(y)^2 - (y^2 - 1) U_{M-1}(y)^2 = 1`.
  - `schur_secular_identity`: Exact real scalar `2 x 2` Schur-complement identity for `v_1 + v_2 = 0` and asymmetric hopping parameter `g`.
  - `chebU_cos`, `angular_translation_formula`, `chebE_chebO_eq`, `chebP_sq_eq`: Trigonometric representation and equivalence between `chebP M (lam^2)` and `U_{M-1}(lam/2)^2`.
- `AntipodalHatanoNelson/ReciprocalConvex.lean` (5 public theorems):
  - `hasDerivAt_polyProd`, `hasDerivAt_inv_polyProd`, `reciprocal_poly_second_deriv`, `reciprocal_poly_second_deriv_pos`, `reciprocal_poly_strict_convex`: Pure algebraic/analytic proof that `(1 / P)''(x) > 0` for any supplied real-root polynomial product `polyProd` on an open pole-free interval where `P(x) > 0`, yielding strict convexity of `4 - x + C / P(x)`.
- `AntipodalHatanoNelson/RealBlockade.lean` (4 public theorems):
  - `opposite_real_no_root_below`, `opposite_real_strict_mono`, `opposite_real_unique_root`, `opposite_real_blockade`: Abstract real-axis blockade theorem under explicit positivity and nondecrease hypotheses for `P` on `[4, inf)` and `[0, inf)`.
- `AntipodalHatanoNelson/LobeAndEndpoint.lean` (4 public theorems):
  - `angular_lobe_ordering`: Strict inequality `angularH M C (theta - pi/M) < angularH M C theta` on `(pi/M, pi/2]` away from `sin(M theta) = 0`.
  - `odd_m_zero_values`, `odd_m_zero_derivative`, `even_m_zero_values`: Exact endpoint formulas `P_{2k+1}(0) = 1`, `P'_{2k+1}(0) = -(M^2 - 1)/4`, `H'(0) < 0 <-> C < 4/(M^2 - 1)`, and `P_{2k+2}(0) = 0, P'_{2k+2}(0) = M^2/4 > 0`.
- `AntipodalHatanoNelson/WitnessM3.lean` (4 public theorems):
  - `chebP_three`, `witness_m3_all_real_window`, `witness_m3_reentrant_quartic`, `witness_m3_critical_ep4`: Concrete `M = 3` witnesses exhibiting three distinct roots in `(0, 1/2)`, `(1/2, 1)`, `(1, 2)` at `C = 1/8, gamma^2 = 65/16`; root localization to `(0, 1) \cup (1, \infty)` at `gamma^2 = 5`; and exact `x^2 (x - 3/2)` factorization at critical `C = 1/2, gamma^2 = 9/2`.
- `AntipodalHatanoNelson/AxiomAudit.lean`: `#print axioms` audit across all 23 public theorems verifying strictly `[propext, Classical.choice, Quot.sound]`.
- `Challenge.lean`: Compact (`<= 250` lines) human-auditable statement-only file covering 14 representative exported theorems, verified by `lean-challenge-check`.

## Building and Auditing

```bash
lake build
lake env lean AntipodalHatanoNelson/AxiomAudit.lean
```
