# Provenance

Author model family: Gemini (Google)
Referee model family: ChatGPT (OpenAI)
Priority auditor model family: ChatGPT (OpenAI)

## Commit log

| Date (UTC) | Commit | Milestone |
|---|---|---|
| 2026-12-30 | `229b483` | Formulation, Schur-Chebyshev proofs, Lean 4 formalization, zero-libm C99 Sturm certifier, Python suite, and figures |
| 2026-12-30 | round 1 fixes | Incorporated round 1 cross-family referee corrections (critical EP4 count, odd-M Eq. (5) bound, Lean trust-boundary precision, M=5 window plateau, SymPy EP4 nullity check) |

## Authorship

- Idea and mathematical direction: Michaël Perreault.
- AI assistance: disclosed in the paper's `Use of AI` section using canonical product-family names, checked by an independent cross-family referee.

## Unformalized-Prose Lemma Inventory

| Lemma / Result | Status (new or cited) | Why not in Lean/C99 | Checked by independent referee family |
|---|---|---|---|
| Matrix-to-Schur determinant reduction `(ZS)H=-H(ZS)`, Lemma 1 (`det(lam I - T_m) = U_m(lam/2)`), and complex extension (`lam, v_1, v_2 in C`) | new (classical tridiagonal cofactor) | Finite-matrix block determinant bookkeeping not lifted to Mathlib matrices (and Lean `schur_secular_identity` is stated over `R`); verified numerically for `M = 2..10` in `code/verify.py` | ChatGPT (OpenAI) |
| Lemma 2 root factorization `P_M(x) = prod (x - r_i)` for general `M` and hypothesis discharge for `RealBlockade.lean` / `ReciprocalConvex.lean` | new | Root-product factorization of `U_{M-1}(sqrt(x)/2)^2` and half-closed interval extension `[0, alpha_1)` remain analytic in prose; sampled rational polynomial root counts certified up to `M = 7` in `code/certify_antipodal_hn.c` and numerically checked for `M = 2..10` in `code/verify.py` | ChatGPT (OpenAI) |
| Theorem 3 lobe-minimum attainment, IVT/extreme-value intersection assembly, and `witness_m3_reentrant_quartic` branch uniqueness | new | `LobeAndEndpoint.lean` proves the angular translation inequality and endpoint formulas `P_M(0), P'_M(0), H'(0)`, while full-spectrum root counting across thresholds rests on the prose proof (supplemented on sampled rational cases by `code/certify_antipodal_hn.c`) | ChatGPT (OpenAI) |
| Proposition 1 Jordan block orders (`EP2`, critical `EP4`) and large-`gamma` Puiseux asymptotic `lambda_+- = +- i gamma -+ 2i/gamma + O(gamma^-3)` | new | Jordan minimal-polynomial and Big-O Puiseux expansions not formalized in Lean 4; critical `EP4` (`x^2` divisibility and `[1,2,3,4,4]` nullities) and `gamma = 200` escape verified in `code/verify.py` | ChatGPT (OpenAI) |

## Cross-Family Adversarial Priority Audit

- Auditor model family: ChatGPT (OpenAI)
- Adjacent works audited (proof bodies and intermediate estimates checked): L. Jin and Z. Song, *Parity-time symmetry under magnetic flux*, Phys. Rev. A 93 (2016), 062110 (`arXiv:1605.08953`); N. Hatano and D. R. Nelson (`Phys. Rev. Lett.` 77, 1996; `Phys. Rev. B` 56, 1997; `Phys. Rev. B` 58, 1998); C. M. Bender and S. Boettcher (`Phys. Rev. Lett.` 80, 1998).
- Scope note: Inspected full proof bodies and Eq. (11) of Jin and Song (2016), not merely title/abstract keyword searches, plus 5-source `lit-check` on 2026-12-30 (arXiv, Crossref, Zenodo, GitHub, Hexagon; OpenAlex returned HTTP 429).
- Verdict: CLEAR. Jin and Song (2016) treat a Hermitian ring under real magnetic flux `Phi` (`sin^2(Phi/2) in [0, 1]`) without imaginary-flux continuation (`Phi = 2 i M g`), opposite-real impurity blockade, reciprocal-polynomial strict convexity, angular lobe ordering, or the odd-`M` open all-real window criterion `4 sinh^2(M g) < 4/(M^2 - 1)`.
