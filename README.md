# Complete Real-Spectrum Classification, Parity Dichotomy, and Open All-Real Window in the Zero-Sum Two-Antipodal-Impurity Hatano-Nelson Ring

Michaël Perreault, ORCID [0009-0003-0017-7658](https://orcid.org/0009-0003-0017-7658), Independent researcher.

Version 1.0.1, 2026-12-31.

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25822577.svg)](https://doi.org/10.5281/zenodo.25822577)

Archived at [doi:10.5281/zenodo.25822577](https://doi.org/10.5281/zenodo.25822577).

This research paper establishes the exact polynomial secular equation and complete real-spectrum classification of the `2M`-site (`M >= 2`) periodic Hatano-Nelson ring with nonreciprocal hopping `e^{+- g}` (`g > 0`) and two antipodal impurities `v_1 |0><0| + v_2 |M><M|` of zero total potential `v_1 + v_2 = 0`.

## Main results

- **Exact secular law and 1D eigenspaces (Theorem 1).** Setting `x = lam^2`, `sigma = v_1 v_2`, `C = 4 sinh^2(M g) > 0`, and `P_M(x) = U_{M-1}(sqrt(x)/2)^2`, a `2 x 2` Schur-complement reduction yields `(lam^2 - 4 + sigma) P_M(lam^2) = C`, and every eigenvalue has geometric multiplicity `1` (while non-real `sigma` admits zero real eigenvalues).
- **Real-axis blockade (Theorem 2).** For opposite real impurities `v_1 = -v_2 = v` (`sigma = -v^2 <= 0`), every real eigenvalue satisfies `lam^2 > 4 + v^2` and there are precisely `2` simple real eigenvalues `+- sqrt(x_0)` for all `v in R`, with zero interior real collisions.
- **Parity classification and open all-real window (Theorem 3).** For PT-symmetric gain and loss `v_1 = -v_2 = i gamma` (`gamma > 0`, `sigma = gamma^2`), real eigenvalues correspond to nonnegative roots of `H(x) = 4 - x + C / P_M(x) = gamma^2`. Strict convexity of `1 / P_M` and angular translation `theta -> theta - pi/M` strictly order all lobe thresholds away from critical values:
  - **Even `M >= 2`:** `x = 0` is a simple pole (`n_real == 2` for `M = 2`, and for even `M >= 4`, `n_real(gamma)` increases monotonically `2 -> 6 -> ... -> 2M - 2` across `M/2 - 1` ordered thresholds, never reaching `2M`).
  - **Odd `M >= 3`:** `x = 0` is regular with `H(0) = 4 + C` and `H'(0) = -1 + C(M^2 - 1)/4`. For `C > 4/(M^2 - 1)`, `n_real(gamma)` rises monotonically to `2M - 2` and never reaches `2M` (while at critical `C = 4/(M^2 - 1)`, `n_real <= 2M - 2` except at the isolated EP4 threshold `gamma^2 = 4 + C`). For `C < 4/(M^2 - 1)`, an interior minimum `gamma_{*,L}^2 < 4 + C` opens a strictly bounded open all-real window `(gamma_{*,L}^2, 4 + C)` with `n_real = 2M` simple eigenvalues, followed by reentrant loss `2M -> 2M - 2` via a zero-energy collision at `gamma^2 = 4 + C` (specific to odd `M`).
- **Threshold Jordan structure and asymptotics (Proposition 1).** Positive tangency thresholds yield pairs of real EP2s; for odd `M >= 3`, `lambda = 0` at `gamma^2 = 4 + C` is an EP2 for `C != 4/(M^2 - 1)` and an EP4 at `C = 4/(M^2 - 1)`; as `gamma -> +inf`, `2M - 2` eigenvalues stay real while two escape along `+- i gamma`.

## Contents

| Path | What it is |
|:--|:--|
| `paper.md`, `antipodal-hatano-nelson-parity-all-real-window.pdf` | the research paper |
| `intro/intro.md`, `intro/intro.pdf` | an introduction for non-specialists |
| `lean/` | Lean 4 project on Mathlib `v4.36.0` (including `Challenge.lean`) |
| `code/` | zero-libm C99 exact Sturm certifier, Python checks, and figure generator |
| `figures/` | the three figures, as PDF and PNG |
| `results/` | archived C99, Lean 4, and Python outputs and file checksums |
| `PROVENANCE.md` | how the paper was made and what is formalized |

## Verification

```
pip install -r code/requirements.txt
make check      # Python matrix & 50-digit verification (zero SciPy)
make c99        # zero-libm C99 exact Sturm certifier (-O0 == -O2 == UBSan+ASan, FMA=0)
make figures    # redraws all three figures
make pdf        # compiles the paper and intro PDFs
make lean       # needs elan; downloads the Mathlib cache and builds Lean 4
```

The Lean 4 project (`lean/`) builds cleanly (`lake build`, 18,264 jobs, exit 0, with standard Mathlib module warnings) with zero `sorry`, zero `native_decide`, and standard axioms (`[propext, Classical.choice, Quot.sound]`) across all 23 audited public theorem declarations in `lean/AntipodalHatanoNelson/AxiomAudit.lean`, plus external kernel verification via `leanchecker` and `lean-challenge-check`.

## Cite as

Michaël Perreault, *Complete Real-Spectrum Classification, Parity Dichotomy, and Open All-Real Window in the Zero-Sum Two-Antipodal-Impurity Hatano-Nelson Ring*, research paper, version 1.0.1, 2026. See `CITATION.cff`.

## Licenses

The text and figures are licensed under CC BY 4.0 (`LICENSE-paper.md`). The accompanying code and Lean project are licensed under the MIT License (`LICENSE`).
