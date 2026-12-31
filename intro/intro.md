---
title: "Parity and open real windows in an asymmetric ring with balanced opposite impurities"
description: "A plain-language introduction to the paper: in an asymmetric quantum ring with two opposite boundary sites of zero total potential, alternating gain and loss can restore a completely real set of vibration frequencies in an open window only when the half-ring length is odd and the directional asymmetry stays below an exact threshold."
author: "Michaël Perreault"
date: "2026-12-31"
format: "article"
mainfont: "Latin Modern Roman"
mainfontoptions: "SmallCapsFont=Latin Modern Roman Caps"
sansfont: "Latin Modern Sans"
monofont: "Latin Modern Mono"
greekfont: "cmunrm.otf"
greekfontoptions: "BoldFont=cmunbx.otf,ItalicFont=cmunti.otf,BoldItalicFont=cmunbi.otf"
toc: false
header_footer_policy: "all"
footer: "© 2026 Michaël Perreault · CC BY 4.0"
pageof: true
date_footer: "YYYY-MM-DD"
header-includes:
  - \usepackage{float}
  - \floatplacement{figure}{H}
header_title: "Parity and open real windows"
---

**Abstract.** A crystal ring whose waves hop more easily clockwise than counterclockwise, known as the Hatano-Nelson ring (with hopping asymmetry $g > 0$), normally loses almost all of its real vibration frequencies and scatters its spectrum into a loop in the complex plane. What happens when we place two impurities on opposite sides of a ring with $2M$ sites whose strengths cancel in sum? This introduction explains a complete classification proved in the accompanying research paper. If the two impurities are real and opposite (a hill at one site and a matching well at the opposite site), the directional drift prevents interior modes from staying real and leaves only two real frequencies, no matter how strong the impurities are. If instead one site amplifies waves and the opposite site absorbs them at the same rate, real frequencies return away from thresholds, governed by a sharp even-odd split in the half-ring length $M$. For $M = 2$, the real count stays fixed at two; for even $M \ge 4$, it climbs in quantized steps of four from $2$ to $2M - 2$ and never reaches all $2M$ modes. For odd $M \ge 3$, all $2M$ frequencies become simple and real inside a strictly bounded open window of gain and loss if and only if the hopping asymmetry satisfies $4\sinh^2(Mg) < 4/(M^2 - 1)$, before two frequencies collide at zero and escape along the imaginary axis.

**Keywords.** Hatano-Nelson model; non-Hermitian ring; PT symmetry; parity dichotomy; exceptional points.

*Version 1.0.1, 2026-12-31. DOI: [10.5281/zenodo.25822577](https://doi.org/10.5281/zenodo.25822577). This text is licensed under CC BY 4.0.*

# Asymmetric rings and complex frequencies {#sec.oneway}

In an ordinary closed ring of $N$ quantum sites where a particle hops with equal strength left and right, every allowed energy is a real number, corresponding to standing waves that neither grow nor decay in time. Naomichi Hatano and David Nelson [HN96; HN97] asked what happens when an imaginary vector potential makes hopping stronger in one direction (weight $e^g$) than the other (weight $e^{-g}$). Under periodic boundary conditions, the standing waves disappear and the energies trace an ellipse in the complex plane, with only one or two energies remaining real.

Adding two opposite impurities on a ring of even length $N = 2M$ sets up a competition between this directional drift and local scattering. Because the impurities sit at antipodal sites $0$ and $M$ with opposite values $v_1 + v_2 = 0$, the ring retains a hidden symmetry: shifting halfway around the ring by $M$ sites preserves the asymmetric hopping direction while swapping the two impurities. When the impurities are balanced gain and loss ($v_1 = i\gamma$ and $v_2 = -i\gamma$), combining the half-ring shift with complex conjugation produces a generalized parity-time (PT) symmetry [BB98].

# Real hills versus gain and loss {#sec.hills}

Why do real impurities and gain-loss impurities behave so differently? By eliminating all $2M - 2$ clean sites between $0$ and $M$, the eigenvalue equation for an energy eigenvalue $\lambda$ collapses to a single polynomial equation in $x = \lambda^2$:
$$(\lambda^2 - 4 + v_1 v_2) P_M(\lambda^2) = 4\sinh^2(Mg),$$
where $P_M(x) := U_{M-1}(\sqrt{x}/2)^2$ is the square of the degree-$(M - 1)$ Chebyshev polynomial $U_{M-1}$ of the second kind; all roots of $P_M$ in the variable $x$ lie in $[0, 4)$.

When the impurities are real and opposite ($v_1 = -v_2 = v$), their product is $v_1 v_2 = -v^2 \le 0$. For any candidate energy inside the band $\lambda^2 \le 4 + v^2$, the left-hand side of the secular equation is nonpositive while the right-hand side is strictly positive. No real eigenvalue can enter that interval, and above $4 + v^2$ the polynomial rises strictly, leaving a single positive root $x_0 > 4 + v^2$ and therefore **exactly two** real eigenvalues $\pm\sqrt{x_0}$ for every $v$.

When the impurities are balanced gain and loss ($v_1 = i\gamma$, $v_2 = -i\gamma$), the sign flips to $v_1 v_2 = +\gamma^2 > 0$, allowing solutions of
$$\gamma^2 = H(x) = 4 - x + \frac{C}{P_M(x)} \qquad \bigl(C = 4\sinh^2(Mg)\bigr)$$
inside the pockets between the roots of $P_M(x)$. On every pocket, $H(x)$ is strictly convex and shaped like a U-shaped bowl, so raising $\gamma^2$ past the bottom of a bowl adds two positive $x$-roots (four real eigenvalues). Using an angular change of variables, the bottoms of these bowls rise strictly from the outer band edge inward.

# Why parity opens and closes the all-real window {#sec.parity}

The crucial difference between even $M$ and odd $M$ sits right at zero energy $x = 0$.

1. **Even $M$:** Zero is a root of $P_M(x)$, so $H(x)$ blows up to $+\infty$ at $x = 0$. Because there is no regular half-bowl touching $x = 0$, $M = 2$ stays flat at $2$ real eigenvalues, and for even $M \ge 4$ raising $\gamma^2$ sweeps through $M/2 - 1$ full bowls in steps of four to lift the real count from $2$ to $2M - 2$, never reaching $2M$.
2. **Odd $M \ge 3$:** Here $P_M(0) = 1$, so $H(0) = 4 + C$ is finite and the innermost pocket is a half-bowl $[0, a_1)$ anchored at $x = 0$, where $a_1 = 4\sin^2(\pi/(2M))$ is the smallest positive root of $P_M$. Its slope at zero is $H'(0) = -1 + C(M^2 - 1)/4$. Recall that an exceptional point of order $k$ (written EP$k$) is a threshold where $k$ eigenvalues coalesce into a single non-diagonalizable Jordan block. When the directional drift is strong ($C \ge 4/(M^2 - 1)$), $H(x)$ climbs immediately from $4 + C$, so crossing $\gamma^2 = 4 + C$ adds only two real eigenvalues ($2M - 4 \to 2M - 2$, briefly reaching algebraic multiplicity $2M$ only at the isolated critical EP4 threshold $C = 4/(M^2 - 1), \gamma^2 = 4 + C$). When the drift is weak ($C < 4/(M^2 - 1)$), $H(x)$ dips below $4 + C$ before climbing to $+\infty$ at $a_1$, attaining an interior minimum $\gamma_*^2 := \gamma_{*,L}^2$ on the innermost half-lobe ($L = (M-1)/2$). That dip opens a **strictly bounded open window** $(\gamma_*^2, 4 + C)$ where all $2M$ eigenvalues are simple and real, after which two eigenvalues collide at $\lambda = 0$ at $\gamma^2 = 4 + C$ (an EP2 collision) and escape onto the imaginary axis.

Figure 1 contrasts these parity-dependent eigenvalue staircases with the complex-plane motion for $M = 3$ across the bounded all-real window.

![Left: real eigenvalue count $n_{\mathrm{real}}(\gamma)$ as a function of $\gamma^2$ across $0.05 \le \gamma^2 \le 5.5$ for odd $M = 5$ ($L = 2$, $C = 1/20 < 1/6$, reaching all $10$ real eigenvalues on $(\approx 3.9967, 4.05)$), even $M = 4$ ($C = 1/5$, saturating at $6$), odd $M = 3$ ($L = 1$, $C = 1/8 < 1/2$, reaching all $6$ real eigenvalues on $(\approx 3.945, 4.125)$), and opposite real impurities (constant $2$). Right: complex-plane trajectories for $M = 3, C = 1/8$, showing the zero-energy EP2 collision at $\gamma^2 = 33/8$.](../figures/fig2_parity_staircase_and_locus.png){width=94%}

<!-- audio-description
Figure 1 has two panels. Left panel: step plots of the number of real eigenvalues n_real(gamma) versus gamma^2 from 0.05 to 5.5. Opposite real impurities stay flat at n_real = 2 (dotted gray line). Even M = 4 (dash-dot green) rises from 2 to 6 and stays at 6. Odd M = 3 with C = 1/8 (dashed orange) rises to 6 on (approx 3.945, 4.125) and drops to 4. Odd M = 5 with C = 1/20 (solid blue) rises 2 -> 6 -> 10 on (approx 3.9967, 4.05) and drops to 8. Right panel: complex-plane eigenvalues for M = 3, C = 1/8 colored by gamma^2 in [0.1, 6.5], illustrating complex conjugate pairs merging onto the real axis and two real eigenvalues colliding in an EP2 at the origin at gamma^2 = 33/8 before escaping along the imaginary axis.
-->

Inside the bounded window all six eigenvalues sit on the real line, and at $\gamma^2 = 4 + C$ two eigenvalues meet at the origin and turn vertically onto the imaginary axis.

# Scope {#sec.scope}

The classification applies to periodic rings of even length $N = 2M$ ($M \ge 2$) with uniform positive asymmetry $g > 0$ and two antipodal impurities satisfying $v_1 + v_2 = 0$. Non-antipodal impurity separations, odd ring lengths $N$, nonzero total impurity potential $v_1 + v_2 \ne 0$, and interacting many-body Hatano-Nelson chains lie outside the scope of this work.

# How the work is checked {#sec.check}

All theorems and lemmas are proved in full in the accompanying research paper. Core algebraic identities, strict convexity of $1/P$ for real-root polynomials on pole-free intervals where $P > 0$, abstract real-impurity blockade estimates, angular lobe-translation inequalities, zero-endpoint derivative formulas, and concrete $M = 3$ witnesses are formalized in Lean 4 (`lean/`, 23 audited public theorems across six modules checked by the external Lean kernel verifier, with 14 representative statements matched in the Lean challenge check), while the matrix Schur reduction, root-factorization hypothesis discharge, full-spectrum threshold counting, and Jordan block / large-$\gamma$ asymptotics are proved analytically in the accompanying paper. An independent zero-`libm` C99 exact integer Sturm root counter (`code/`) certifies 31 sampled rational polynomial configurations (32 Sturm checks) and 4 paired sabotage mutants with `FMA=0` and byte-identical output across optimization levels and sanitizers on GCC 13.3 and GCC 15.2, while pure-Python verification scripts (`code/`) cross-check matrix eigenvalues, exact critical EP4 Jordan nullities, and 50-digit polynomial roots up to $M = 10$.

# Acknowledgements {#sec.ack .unnumbered}

We are grateful to Liang Jin and Zhi Song, whose transfer-matrix secular analysis in *Parity-time symmetry under magnetic flux*, *Phys. Rev. A* **93** (2016) [JS16], led us to the imaginary-flux continuation on which the paper is built.

# Use of AI {#sec.ai .unnumbered}

Gemini (Google) and ChatGPT (OpenAI) were used in December 2026, under the author's direction, for drafting, figures and checks.

# Read the research paper {#sec.read .unnumbered}

*Complete Real-Spectrum Classification, Parity Dichotomy, and Open All-Real Window in the Zero-Sum Two-Antipodal-Impurity Hatano-Nelson Ring*, Michaël Perreault. Research paper, version 1.0, 2026-12-30 (in the same archive as this text). It contains the full statements, proofs, Lean 4 formalization, C99 and Python verification suites, and figures.

# References {#sec.refs .unnumbered}

- **[BB98]** C. M. Bender, S. Boettcher, *Real spectra in non-Hermitian Hamiltonians having PT symmetry*, Phys. Rev. Lett. **80** (1998), no. 24, 5243-5246, doi:10.1103/PhysRevLett.80.5243, arXiv:physics/9712001.
- **[HN96]** N. Hatano, D. R. Nelson, *Localization transitions in non-Hermitian quantum mechanics*, Phys. Rev. Lett. **77** (1996), no. 3, 570-573, doi:10.1103/PhysRevLett.77.570, arXiv:cond-mat/9603165.
- **[HN97]** N. Hatano, D. R. Nelson, *Vortex pinning and non-Hermitian quantum mechanics*, Phys. Rev. B **56** (1997), no. 14, 8651-8673, doi:10.1103/PhysRevB.56.8651, arXiv:cond-mat/9705290.
- **[JS16]** L. Jin, Z. Song, *Parity-time symmetry under magnetic flux*, Phys. Rev. A **93** (2016), no. 6, 062110, doi:10.1103/PhysRevA.93.062110, arXiv:1605.08953.
