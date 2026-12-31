---
title: "Complete Real-Spectrum Classification, Parity Dichotomy, and Open All-Real Window in the Zero-Sum Two-Antipodal-Impurity Hatano-Nelson Ring"
description: "We classify the real spectrum of the 2M-site periodic Hatano-Nelson ring with two zero-sum antipodal impurities: opposite real impurities always leave two real eigenvalues, whereas PT gain-loss follows a sharp parity dichotomy. Even M climbs monotonically to at most 2M-2, while odd M at least 3 opens a bounded all-real 2M window iff 4 sinh^2(M g) stays below 4/(M^2 - 1)."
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
header_title: "Antipodal Hatano-Nelson real spectrum"
---

Michaël Perreault, ORCID 0009-0003-0017-7658, Independent researcher.

**Abstract.** We establish a complete classification of the real eigenvalues of the $2M$-site ($M \ge 2$) periodic Hatano-Nelson ring $H(g; v_1, v_2)$ with nonreciprocal hopping $e^{\pm g}$ ($g > 0$) and two antipodal impurities $v_1 |0\rangle\langle 0| + v_2 |M\rangle\langle M|$ of zero total potential $v_1 + v_2 = 0$. Setting $x = \lambda^2$, $\sigma = v_1 v_2$, $C = 4\sinh^2(Mg) > 0$, and $P_M(x) = U_{M-1}(\sqrt{x}/2)^2$, a $2\times 2$ Schur-complement reduction yields the exact polynomial secular law $(\lambda^2 - 4 + \sigma) P_M(\lambda^2) = C$ and proves that every eigenspace is one-dimensional. For opposite real impurities $v_1 = -v_2 = v \in \mathbb{R}$ ($\sigma = -v^2 \le 0$), every real eigenvalue satisfies $\lambda^2 > 4 + v^2$ and the real spectrum consists of exactly two simple eigenvalues $\pm\sqrt{x_0}$ for all $v \in \mathbb{R}$, with zero interior collisions. For PT-symmetric gain and loss $v_1 = -v_2 = i\gamma$ ($\gamma > 0$, $\sigma = \gamma^2$), real eigenvalues correspond to nonnegative roots of $H(x) = 4 - x + C/P_M(x) = \gamma^2$. Strict convexity of $1/P_M$ on every pole-free interval and an angular translation identity strictly order all lobe thresholds and yield a sharp parity dichotomy. When $M$ is even, $x = 0$ is a simple pole ($n_{\mathrm{real}} \equiv 2$ for $M = 2$, and for $M \ge 4$ the real eigenvalue count rises monotonically $2 \to 6 \to \dots \to 2M - 2$ across $M/2 - 1$ thresholds, never reaching $2M$). When $M \ge 3$ is odd, $x = 0$ is regular with $H(0) = 4 + C$ and $H'(0) = -1 + C(M^2 - 1)/4$: for $C > 4/(M^2 - 1)$ the count rises monotonically to $2M - 2$, at $C = 4/(M^2 - 1)$ it remains at most $2M - 2$ except at the isolated critical fourth-order exceptional point $\gamma^2 = 4 + C$, and for $C < 4/(M^2 - 1)$ an interior minimum $\gamma_{*,L}^2 < 4 + C$ ($L = (M - 1)/2$) opens a strictly bounded open all-real window $(\gamma_{*,L}^2, 4 + C)$ of $2M$ simple real eigenvalues followed by a reentrant zero collision $2M \to 2M - 2$ at $\gamma^2 = 4 + C$.

**Keywords.** Hatano-Nelson model, non-Hermitian quantum mechanics, PT symmetry, Chebyshev polynomials, exceptional points, spectral classification.

**MSC 2020.** 47B36 (primary); 47A75, 81Q12, 33C45 (secondary).

*Version 1.0.1, 2026-12-31. DOI: [10.5281/zenodo.25822577](https://doi.org/10.5281/zenodo.25822577). Research paper. The text is licensed under CC BY 4.0; the accompanying code is MIT-licensed.*

```{=latex}
\newtheorem{proposition}{Proposition}
\theoremstyle{remark}
\newtheorem{remark}[theorem]{Remark}
```

# Introduction {#sec.intro}

## The model and main questions {#sec.question}

The Hatano-Nelson lattice [HN96; HN97; HN98] is the canonical tight-binding model of nonreciprocal transport and non-Hermitian localization. On a clean periodic ring of $N$ sites with asymmetric nearest-neighbor hoppings $e^{-g}$ and $e^{g}$ ($g > 0$), the Bloch eigenvalues for plane waves $\psi_j = e^{-ikj}$ trace the complex ellipse $\lambda_k = 2\cos(k - ig) = 2\cosh(g + ik)$ ($k \in 2\pi \mathbb{Z}/N$), which is non-real whenever $\sin k \ne 0$, leaving at most two real eigenvalues: $\pm 2\cosh g$ when $N$ is even ($k = 0, \pi$) and $2\cosh g$ when $N$ is odd ($k = 0$). Introducing local onsite potentials breaks translational invariance and competes with the directional drift, raising the fundamental spectral question: when can local gain and loss, or real disorder impurities, restore or obstruct real eigenvalues in a nonreciprocal ring?

In this work we resolve this question completely for the $N = 2M$-site ($M \ge 2$) periodic Hatano-Nelson ring perturbed by two antipodal impurities of zero total potential. Let $\{|0\rangle, |1\rangle, \dots, |2M-1\rangle\}$ be the standard orthonormal basis of $\mathbb{C}^{2M}$, with site indices understood modulo $2M$. For $g > 0$ and $v_1, v_2 \in \mathbb{C}$ satisfying $v_1 + v_2 = 0$, define $H(g; v_1, v_2) \in \mathbb{C}^{2M \times 2M}$ by
$$(H(g; v_1, v_2)\psi)_j = e^{-g}\psi_{j+1} + e^{g}\psi_{j-1} + v_1 \delta_{j,0}\psi_0 + v_2 \delta_{j,M}\psi_M \qquad (j \in \mathbb{Z}/2M\mathbb{Z}). \tag{1}$$
Set $\sigma := v_1 v_2 \in \mathbb{C}$ and $C := 4\sinh^2(Mg) > 0$. The two distinguished zero-sum regimes are:

1. **Opposite real impurities:** $v_1 = +v$, $v_2 = -v$ ($v \in \mathbb{R}$), so $\sigma = -v^2 \le 0$.
2. **PT-symmetric gain and loss:** $v_1 = +i\gamma$, $v_2 = -i\gamma$ ($\gamma > 0$), so $\sigma = +\gamma^2 > 0$.

When $g > 0$, ordinary spatial reflection $j \mapsto -j \pmod{2M}$ exchanges $e^{-g}$ and $e^g$ and therefore fails to commute with $H$ even up to conjugation. Instead, the relevant antiunitary symmetry in the gain-loss regime is the half-ring translation $S$ ($(S\psi)_j = \psi_{j+M \bmod 2M}$) composed with complex conjugation $K$: since $S$ preserves the cyclic orientation $j \mapsto j + 1$ while exchanging sites $0$ and $M$, we have $(SK) H(g; i\gamma, -i\gamma) (SK)^{-1} = H(g; -i\gamma, i\gamma)^* = H(g; i\gamma, -i\gamma)$ (here complex conjugation acts entrywise in the site basis, and $(SK)^2 = I_{2M}$). Moreover, for arbitrary $v_1 + v_2 = 0$, combining $S$ with the bipartite chiral gauge $Z = \mathrm{diag}((-1)^j)_{j=0}^{2M-1}$ yields $(ZS) H(g; v_1, v_2) (ZS)^{-1} = -H(g; v_1, v_2)$, so the entire spectrum is symmetric under $\lambda \mapsto -\lambda$.

## Main results {#sec.results}

Let $U_n$ denote the Chebyshev polynomial of the second kind ($U_0(y) = 1$, $U_1(y) = 2y$, $U_{n+2}(y) = 2y U_{n+1}(y) - U_n(y)$). Define the degree-$(M-1)$ monic polynomial
$$P_M(x) := U_{M-1}(\sqrt{x}/2)^2, \tag{2}$$
which is a polynomial in $x = \lambda^2$ with integer coefficients and nonnegative roots in $[0, 4)$. Our first result reduces the $2M \times 2M$ eigenvalue problem to an explicit polynomial secular law and rules out geometric degeneracies.

```{=latex}
\begin{theorem}[Exact polynomial secular law and 1D eigenspaces]\label{thm:secular}
```

Let $M \ge 2$, $g > 0$, and $v_1, v_2 \in \mathbb{C}$ satisfy $v_1 + v_2 = 0$, with $\sigma = v_1 v_2$ and $C = 4\sinh^2(Mg) > 0$. Then for every $\lambda \in \mathbb{C}$,
$$\det(\lambda I_{2M} - H(g; v_1, v_2)) = (\lambda^2 - 4 + \sigma) P_M(\lambda^2) - C. \tag{3}$$
Furthermore, every eigenvalue $\lambda$ of $H(g; v_1, v_2)$ has geometric multiplicity exactly $1$.

```{=latex}
\end{theorem}
```

<!-- statement
id: thm.secular
label: PROVED
-->

In fact, for any nonreal product $\sigma \notin \mathbb{R}$, (3) forbids real eigenvalues altogether: if $\lambda \in \mathbb{R}$ ($x = \lambda^2 \ge 0$), taking imaginary parts in $(x - 4 + \sigma)P_M(x) = C > 0$ forces $\mathrm{Im}(\sigma) P_M(x) = 0$, impossible since $C > 0$ implies $P_M(x) \ne 0$. Thus every ring with real eigenvalues has $\sigma \in \mathbb{R}$, splitting completely into the two zero-sum regimes $\sigma \le 0$ and $\sigma > 0$.

In the case of opposite real impurities, the nonreciprocal drift completely blocks the band interior from supporting real eigenvalues, regardless of impurity strength.

```{=latex}
\begin{theorem}[Real-axis blockade for opposite real impurities]\label{thm:blockade}
```

Let $M \ge 2$, $g > 0$, and $v_1 = -v_2 = v \in \mathbb{R}$ ($\sigma = -v^2 \le 0$). Then every real eigenvalue $\lambda$ of $H(g; v, -v)$ satisfies $\lambda^2 > 4 + v^2$, and the equation $(x - 4 - v^2) P_M(x) = C$ has a unique positive root $x_0 \in (4 + v^2, \infty)$. Consequently, for every $v \in \mathbb{R}$, $H(g; v, -v)$ has precisely two simple real eigenvalues $\pm\sqrt{x_0}$, with zero interior real collisions at any impurity strength.

```{=latex}
\end{theorem}
```

<!-- statement
id: thm.blockade
label: PROVED
-->

In the PT-symmetric gain-loss regime $v_1 = -v_2 = i\gamma$ ($\gamma > 0$, $\sigma = \gamma^2$), real eigenvalues correspond to nonnegative solutions $x = \lambda^2 \ge 0$ of (3). Since $C > 0$, no root can lie in the zero set $Z(P_M) = \{x \in \mathbb{R} : P_M(x) = 0\}$, and (3) on $\mathbb{R}_{\ge 0} \setminus Z(P_M)$ is equivalent to
$$\gamma^2 = H(x) := 4 - x + \frac{C}{P_M(x)}. \tag{4}$$
The structure of $Z(P_M)$ near $x = 0$ depends on the parity of $M$, creating a complete parity classification and an exact criterion for a bounded all-real spectral window. Let $t := \gamma^2 > 0$, and let $n_{\mathrm{real}}(\gamma)$ denote the number of real eigenvalues of $H(g; i\gamma, -i\gamma)$ counted with algebraic multiplicity (away from critical thresholds, all real eigenvalues are simple). Let $L' := \lfloor (M-1)/2 \rfloor$ and label the strictly positive roots of $P_M$ in increasing order as $0 < r_1 < \dots < r_{L'} < 4$, where $r_{L'+1-k} = 4\cos^2(k\pi/M)$ for $1 \le k \le L'$.

```{=latex}
\begin{theorem}[Parity classification and odd-$M$ open all-real window]\label{thm:parity}
```

Let $M \ge 2$, $g > 0$, $C = 4\sinh^2(Mg) > 0$, and $v_1 = -v_2 = i\gamma$ with $\gamma > 0$ ($t = \gamma^2$). On every bounded pole-free interval of $H(x)$ in $[0, \infty) \setminus Z(P_M)$, the second derivative $H''(x) = C (1/P_M)''(x)$ is strictly positive, giving a unique minimizer per lobe, while on the outermost interval $(4\cos^2(\pi/M), \infty)$ one has $H'(x) < -1$. Moreover, the critical lobe thresholds are strictly ordered from outermost to innermost: $\gamma_{*,1}^2 < \gamma_{*,2}^2 < \dots$, yielding the following complete classification away from thresholds (with exact threshold counts recorded in Remark \ref{rem:threshold_counts}):

1. **Even $M \ge 2$:** $x = 0$ is a simple pole of $C/P_M(x)$ with $P_M(0) = 0$ and $P_M'(0) = M^2/4$. When $M = 2$ there are zero bounded lobes and $n_{\mathrm{real}}(\gamma) \equiv 2$. For even $M \ge 4$, there are $M/2 - 1$ strictly ordered positive thresholds $0 < \gamma_{*,1}^2 < \dots < \gamma_{*, M/2-1}^2$, and as $t = \gamma^2$ increases across $(0, \infty) \setminus \{\gamma_{*,k}^2\}$, $n_{\mathrm{real}}(\gamma)$ rises monotonically in steps of $4$,
   $$2 \longrightarrow 6 \longrightarrow \dots \longrightarrow 2M - 2,$$
   with no subsequent loss and never reaching $2M$.
2. **Odd $M \ge 3$:** $x = 0$ is regular with $P_M(0) = 1$, $H(0) = 4 + C$, and $H'(0) = -1 + C(M^2 - 1)/4$. There are $(M-3)/2$ strictly ordered full-lobe thresholds $\gamma_{*,1}^2 < \dots < \gamma_{*,(M-3)/2}^2 < 4 + C$ (none when $M = 3$), followed by the innermost half-lobe $[0, 4\sin^2(\pi/(2M)))$, whose behavior splits sharply at $C_{\mathrm{crit}} := 4/(M^2 - 1)$:
   - **Strong asymmetry ($C \ge 4/(M^2 - 1)$):** $H'(0) \ge 0$, so $H$ is strictly increasing on $[0, 4\sin^2(\pi/(2M)))$ with minimum $4 + C$ at $x = 0$. For $\gamma^2 \ne 4 + C$, crossing $\gamma^2 = 4 + C$ adds one pair of real eigenvalues ($2M - 4 \to 2M - 2$), so away from $\gamma^2 = 4 + C$ (and everywhere if $C > 4/(M^2 - 1)$), $n_{\mathrm{real}}(\gamma)$ rises monotonically to $2M - 2$ and never reaches $2M$; exclusively at the isolated critical point $C = 4/(M^2 - 1)$, $\gamma^2 = 4 + C$, the algebraic multiplicity count reaches $2M$ via a single fourth-order exceptional point (EP4, algebraic multiplicity $4$ and geometric multiplicity $1$) at $\lambda = 0$ before returning to $2M - 2$.
   - **Weak asymmetry ($C < 4/(M^2 - 1)$):** $H'(0) < 0$, so $H$ attains a unique interior minimum $\gamma_{*,L}^2 \in (\gamma_{*,L-1}^2, 4 + C)$ on $(0, 4\sin^2(\pi/(2M)))$ (where $L = (M-1)/2$, omitting $\gamma_{*,L-1}^2$ when $M=3$). Crossing $\gamma_{*,L}^2$ opens a strictly bounded open all-real window $(\gamma_{*,L}^2, 4 + C)$ where $n_{\mathrm{real}}(\gamma) = 2M$ (all eigenvalues real and simple). At the upper boundary $\gamma^2 = 4 + C$, a zero-energy second-order exceptional point (EP2, algebraic multiplicity $2$ and geometric multiplicity $1$) maintains algebraic multiplicity $2M$ on the closed all-real set $[\gamma_{*,L}^2, 4 + C]$ and removes two real eigenvalues ($2M \to 2M - 2$), leaving $n_{\mathrm{real}}(\gamma) = 2M - 2$ for all $\gamma^2 > 4 + C$.

```{=latex}
\end{theorem}
```

<!-- statement
id: thm.parity
label: PROVED
-->

We also record the exact algebraic and geometric multiplicities at every threshold as well as the large-$\gamma$ behavior of the two non-real eigenvalues.

```{=latex}
\begin{proposition}[Threshold Jordan structure and large-$\gamma$ asymptotics]\label{prop:thresholds}
```

Under the hypotheses of Theorem \ref{thm:parity}:

1. At any positive lobe minimum $\gamma^2 = \gamma_{*,k}^2$ ($x_{*,k} > 0$), the eigenvalues $\pm\sqrt{x_{*,k}}$ are two distinct real second-order exceptional points (EP2, algebraic multiplicity $2$, geometric multiplicity $1$).
2. For odd $M \ge 3$ at $\gamma^2 = 4 + C$: if $C \ne 4/(M^2 - 1)$, then $\lambda = 0$ is an EP2 (algebraic multiplicity $2$, geometric multiplicity $1$); at the critical coupling $C = 4/(M^2 - 1)$, $\lambda = 0$ is a fourth-order exceptional point (EP4, algebraic multiplicity $4$, geometric multiplicity $1$).
3. As $\gamma \to +\infty$, for every $M \ge 2$ and $g > 0$, exactly $2M - 2$ eigenvalues remain real (with their squares $\lambda^2$ approaching the roots of $P_M(x)$), while the two remaining eigenvalues escape along the imaginary axis as $\lambda_{\pm}(\gamma) = \pm i\gamma \mp 2i/\gamma + O(\gamma^{-3})$.

```{=latex}
\end{proposition}
```

<!-- statement
id: prop.thresholds
label: PROVED
-->

```{=latex}
\begin{remark}[Algebraic counts at thresholds]\label{rem:threshold_counts}
```
At any positive lobe minimum $\gamma^2 = \gamma_{*,k}^2$ ($x_{*,k} > 0$), the double $x$-root yields two EP2s (double eigenvalues $\pm\sqrt{x_{*,k}}$, total algebraic multiplicity $4$), so $n_{\mathrm{real}}(\gamma)$ agrees with its right-hand limit as $\gamma^2 \to (\gamma_{*,k}^2)^+$. Exclusively for odd $M \ge 3$, the closed all-real set is $[\gamma_{*,L}^2, 4 + C]$ (whose simple-spectrum interior is the open window $(\gamma_{*,L}^2, 4 + C)$) when $C < 4/(M^2 - 1)$ and the isolated singleton $\{4 + C\}$ at criticality $C = 4/(M^2 - 1)$; for all even $M \ge 2$ and for strictly strong odd $M$ ($C > 4/(M^2 - 1)$), the all-real set is empty.
```{=latex}
\end{remark}
```

Notice that in Theorem \ref{thm:parity}, for odd $M \ge 3$, the weak-asymmetry criterion $C < 4/(M^2 - 1)$ is equivalent to the directional hopping asymmetry $g$ satisfying
$$\sinh(Mg) < \frac{1}{\sqrt{M^2 - 1}}. \tag{5}$$
In particular, for any fixed odd $M \ge 3$, PT-symmetric all-real restoration in an open gain-loss interval holds if and only if (5) holds.

## Relation to prior work {#sec.prior}

The Hatano-Nelson model was introduced in [HN96; HN97; HN98] to model vortex-line depinning in type-II superconductors, where nonreciprocal hopping shifts the spectrum into complex loops under periodic boundary conditions. In the Hermitian-hopping PT-symmetric literature following Bender and Boettcher [BB98], Jin and Song [JS16, Eq. (11)] derived the trigonometric secular relation $(1 - \gamma^2/(4\sin^2 k))\sin^2(Mk) = \sin^2(\Phi/2)$ for a $2M$-site Hermitian-hopping ring with two antipodal PT impurities $\pm i\gamma$ threaded by a real magnetic flux $\Phi \in \mathbb{R}$.

Analytically continuing their flux parameter to the imaginary value $\Phi = 2iMg$ converts $\sin^2(\Phi/2)$ into $-\sinh^2(Mg) = -C/4 < 0$ and shifts the Bloch energy term $4\sin^2 k$ across the band edges by continuity into the polynomial equation (3). Crucially, whereas real magnetic flux $\Phi \in \mathbb{R}$ keeps the hopping Hermitian and yields a bounded nonnegative right-hand side $\sin^2(\Phi/2) \in [0, 1]$, imaginary Hatano-Nelson flux makes the hopping nonreciprocal, flips the right-hand side to $-\sinh^2(Mg) = -C/4 < 0$, and allows $C = 4\sinh^2(Mg)$ to take any value on $(0, \infty)$. At small gain, that sign flip destroys the Hermitian $\gamma \to 0$ PT-unbroken phase at $\Phi = 0$ (forcing $n_{\mathrm{real}}(0^+) = 2$ instead of $2M$), produces the real-impurity blockade of Theorem \ref{thm:blockade}, and generates the critical threshold $C_{\mathrm{crit}} = 4/(M^2 - 1)$ separating monotonic restoration from the bounded open all-real window of Theorem \ref{thm:parity}. A literature check dated 30 December 2026 across arXiv, Crossref, Zenodo, GitHub, and Hexagon, together with direct inspection of the historical tight-binding and PT-symmetry works, found no prior proof of Theorems \ref{thm:blockade} or \ref{thm:parity} in the sources searched.

# Exact secular equation and eigenspace structure {#sec.secular}

## Bipartite chiral-shift anticommutation and gauge reduction {#sec.gauge}

Let $S$ be the half-ring shift $(S\psi)_j = \psi_{j+M \bmod 2M}$ and $Z = \mathrm{diag}((-1)^j)_{j=0}^{2M-1}$. For any $j \in \mathbb{Z}/2M\mathbb{Z}$,
$$(Z S H(g; v_1, v_2)\psi)_j = (-1)^j \bigl(e^{-g}\psi_{j+M+1} + e^g\psi_{j+M-1} + v_1\delta_{j+M,0}\psi_0 + v_2\delta_{j+M,M}\psi_M\bigr),$$
while
$$(H(g; v_1, v_2) Z S \psi)_j = e^{-g}(-1)^{j+1}\psi_{j+M+1} + e^g(-1)^{j-1}\psi_{j+M-1} + v_1\delta_{j,0}(-1)^0\psi_M + v_2\delta_{j,M}(-1)^M\psi_0.$$
For the hopping terms, $(-1)^{j \pm 1} = -(-1)^j$ cancels the sign at every site. For the impurity terms, at $j = 0$ we have $(Z S H \psi)_0 = v_2 \psi_M + (\text{hop})$ while $(H Z S \psi)_0 = v_1 \psi_M + (\text{hop}')$, and at $j = M$ we have $(Z S H \psi)_M = (-1)^M v_1 \psi_0 + (\text{hop})$ while $(H Z S \psi)_M = (-1)^M v_2 \psi_0 + (\text{hop}')$; since $v_1 + v_2 = 0$, both sites reverse sign as well. Hence $(ZS) H(g; v_1, v_2) = -H(g; v_1, v_2) (ZS)$ identically for all $g$ and all $v_1 + v_2 = 0$, so $\det(\lambda I_{2M} - H) = \det(\lambda I_{2M} + H)$ is an even polynomial in $\lambda$.

To isolate the two impurity sites, conjugate $H(g; v_1, v_2)$ by the invertible diagonal gauge matrix $D = \mathrm{diag}(1, e^g, e^{2g}, \dots, e^{(2M-1)g})$. For $\widetilde{H} := D^{-1} H D$, the entries are
$$\widetilde{H}_{j, j+1} = e^{-jg} e^{-g} e^{(j+1)g} = 1 \quad (0 \le j \le 2M-2), \qquad \widetilde{H}_{2M-1, 0} = e^{-2Mg},$$
$$\widetilde{H}_{j+1, j} = e^{-(j+1)g} e^{g} e^{jg} = 1 \quad (0 \le j \le 2M-2), \qquad \widetilde{H}_{0, 2M-1} = e^{2Mg},$$
with the diagonal potentials unchanged: $\widetilde{H}_{0,0} = v_1$ and $\widetilde{H}_{M,M} = v_2$. Thus nonreciprocity is concentrated entirely on the single wrap-around bond $(0, 2M-1)$.

## Dirichlet tridiagonal resolvent and proof of Theorem \ref{thm:secular} {#sec.schur}

Let $T_m \in \mathbb{C}^{m \times m}$ ($m \ge 1$) be the symmetric tridiagonal Toeplitz matrix with zeros on the diagonal and ones on the first superdiagonal and subdiagonal. We record the elementary Chebyshev formula for $\lambda I_m - T_m$ and its boundary inverse entries.

```{=latex}
\begin{lemma}[Dirichlet tridiagonal determinant and boundary inverse]\label{lem:tridiag}
```

For every $m \ge 1$ and $\lambda \in \mathbb{C}$, $\det(\lambda I_m - T_m) = U_m(\lambda/2)$. Whenever $U_m(\lambda/2) \ne 0$, the corner entries of $(\lambda I_m - T_m)^{-1}$ satisfy
$$[(\lambda I_m - T_m)^{-1}]_{1,1} = [(\lambda I_m - T_m)^{-1}]_{m,m} = \frac{U_{m-1}(\lambda/2)}{U_m(\lambda/2)}, \qquad [(\lambda I_m - T_m)^{-1}]_{1,m} = [(\lambda I_m - T_m)^{-1}]_{m,1} = \frac{1}{U_m(\lambda/2)}.$$

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.tridiag
label: PROVED
-->

*Proof of Lemma \ref{lem:tridiag}.* Set $d_m(\lambda) := \det(\lambda I_m - T_m)$ with $d_0(\lambda) := 1$. Direct computation gives $d_1(\lambda) = \lambda = U_1(\lambda/2)$ and $d_2(\lambda) = \lambda^2 - 1 = U_2(\lambda/2)$. Expanding $\det(\lambda I_{m+2} - T_{m+2})$ along the first row yields $d_{m+2}(\lambda) = \lambda d_{m+1}(\lambda) - d_m(\lambda)$, which matches $U_{m+2}(\lambda/2) = 2(\lambda/2) U_{m+1}(\lambda/2) - U_m(\lambda/2)$, so $d_m(\lambda) = U_m(\lambda/2)$ for all $m \ge 0$. For the inverse entries, Cramer's rule gives the $(1,1)$ cofactor $d_{m-1}(\lambda) = U_{m-1}(\lambda/2)$ (and similarly $(m,m)$ by symmetry). Deleting row $1$ and column $m$ leaves an $(m-1) \times (m-1)$ upper-triangular matrix whose diagonal entries are all $-1$, so its determinant is $(-1)^{m-1}$, and multiplying by the cofactor sign $(-1)^{1+m}$ gives $+1$; symmetry of $T_m$ gives the $(m,1)$ entry as well. $\square$

*Proof of Theorem \ref{thm:secular}.* Partition the index set $\{0, 1, \dots, 2M-1\}$ into the boundary block $B = \{0, M\}$ and the two decoupled interior chains $I_1 = \{1, \dots, M-1\}$ and $I_2 = \{M+1, \dots, 2M-1\}$ (each of size $m = M - 1 \ge 1$). In block form,
$$\lambda I_{2M} - \widetilde{H} = \begin{pmatrix} A_{BB} & A_{BI_1} & A_{BI_2} \\ A_{I_1 B} & A_{II} & 0 \\ A_{I_2 B} & 0 & A_{II} \end{pmatrix},$$
where $A_{BB} = \mathrm{diag}(\lambda - v_1, \lambda - v_2)$ and $A_{II} = \lambda I_{M-1} - T_{M-1}$. The coupling matrices are
$$A_{BI_1} = \begin{pmatrix} -1 & 0 & \dots & 0 \\ 0 & \dots & 0 & -1 \end{pmatrix}, \qquad A_{I_1 B} = A_{BI_1}^T,$$
$$A_{BI_2} = \begin{pmatrix} 0 & \dots & 0 & -e^{2Mg} \\ -1 & 0 & \dots & 0 \end{pmatrix}, \qquad A_{I_2 B} = \begin{pmatrix} 0 & -1 \\ \vdots & \vdots \\ 0 & 0 \\ -e^{-2Mg} & 0 \end{pmatrix},$$
where the first column of $A_{I_2 B}$ corresponds to site $0$ and the second row of $A_{BI_2}$ corresponds to site $M$ (when $M = 2$, $I_1 = \{1\}$ and $I_2 = \{3\}$ have $m = 1$ site each, so $A_{BI_2}$ has single column $(-e^{2Mg}, -1)^T$ and $A_{I_2 B}$ has single row $(-e^{-2Mg}, -1)$).

For any $\lambda \in \mathbb{C}$ with $U_{M-1}(\lambda/2) \ne 0$, Lemma \ref{lem:tridiag} ensures $A_{II}$ is invertible, and the Schur complement on $B$ is
$$S(\lambda) := A_{BB} - A_{BI_1} A_{II}^{-1} A_{I_1 B} - A_{BI_2} A_{II}^{-1} A_{I_2 B}.$$
Evaluating the four matrix entries via Lemma \ref{lem:tridiag} gives
$$S(\lambda) = \begin{pmatrix} \lambda - v_1 - \dfrac{2 U_{M-2}(\lambda/2)}{U_{M-1}(\lambda/2)} & -\dfrac{1 + e^{2Mg}}{U_{M-1}(\lambda/2)} \\[8pt] -\dfrac{1 + e^{-2Mg}}{U_{M-1}(\lambda/2)} & \lambda - v_2 - \dfrac{2 U_{M-2}(\lambda/2)}{U_{M-1}(\lambda/2)} \end{pmatrix}. \tag{6}$$
Recall the Chebyshev identity $2 T_M(y) = 2y U_{M-1}(y) - 2 U_{M-2}(y)$ (checked immediately by induction on $M$ from $T_1(y) = y U_0(y)$ and $U_M(y) = 2y U_{M-1}(y) - U_{M-2}(y)$), where $T_M$ is the Chebyshev polynomial of the first kind. With $y = \lambda/2$, $\lambda U_{M-1}(\lambda/2) - 2 U_{M-2}(\lambda/2) = 2 T_M(\lambda/2)$. By Schur's determinant identity and Lemma \ref{lem:tridiag},
$$\det(\lambda I_{2M} - \widetilde{H}) = \det(A_{II})^2 \det S(\lambda) = \bigl(2 T_M(\lambda/2) - v_1 U_{M-1}(\lambda/2)\bigr)\bigl(2 T_M(\lambda/2) - v_2 U_{M-1}(\lambda/2)\bigr) - (1 + e^{2Mg})(1 + e^{-2Mg}).$$
Expanding using $v_1 + v_2 = 0$, $\sigma = v_1 v_2$, $(1 + e^{2Mg})(1 + e^{-2Mg}) = 4 + 4\sinh^2(Mg) = 4 + C$, and Pell's identity $T_M(y)^2 - (y^2 - 1) U_{M-1}(y)^2 = 1$ (so $4 T_M(\lambda/2)^2 = 4 + (\lambda^2 - 4) U_{M-1}(\lambda/2)^2$), we obtain
$$\det(\lambda I_{2M} - H(g; v_1, v_2)) = (\lambda^2 - 4 + \sigma) U_{M-1}(\lambda/2)^2 - C = (\lambda^2 - 4 + \sigma) P_M(\lambda^2) - C.$$
Both sides are polynomials of degree $2M$ in $\lambda$, so equality on the dense open set $\{U_{M-1}(\lambda/2) \ne 0\}$ extends identically to all $\lambda \in \mathbb{C}$, proving (3).

Finally, let $\lambda$ be any eigenvalue of $H(g; v_1, v_2)$. Because $C = 4\sinh^2(Mg) > 0$, equation (3) forces $U_{M-1}(\lambda/2)^2 = P_M(\lambda^2) \ne 0$, so $A_{II}$ is invertible at $\lambda$. By block Gaussian elimination, $\ker(\lambda I_{2M} - \widetilde{H})$ is isomorphic to $\ker S(\lambda)$. Since $1 + e^{\pm 2Mg} > 0$, both off-diagonal entries of the $2 \times 2$ matrix $S(\lambda)$ in (6) are strictly nonzero. Thus $\mathrm{rank}\, S(\lambda) \ge 1$, whence $\dim \ker(\lambda I_{2M} - H) = \dim \ker S(\lambda) = 1$. $\square$

## Parity polynomial structure and endpoint derivatives {#sec.poly}

To analyze $P_M(x) = U_{M-1}(\sqrt{x}/2)^2$ in $x = \lambda^2$ without square-root branch cuts near $x = 0$, define the coupled sequence of polynomials $(E_k(x), O_k(x))$ for $k \ge 0$ by
$$E_0(x) = 1, \quad O_0(x) = 1, \qquad E_{k+1}(x) = x\, O_k(x) - E_k(x), \quad O_{k+1}(x) = E_{k+1}(x) - O_k(x). \tag{7}$$
Comparing (7) with $U_{n+2}(t/2) = t U_{n+1}(t/2) - U_n(t/2)$ shows by induction on $k$ that $E_k(t^2) = U_{2k}(t/2)$ and $t\, O_k(t^2) = U_{2k+1}(t/2)$ for all $t \in \mathbb{C}$.

```{=latex}
\begin{lemma}[Parity factorization and zero-endpoint derivatives of $P_M$]\label{lem:poly}
```

For every $M \ge 2$, $P_M(x)$ is a monic polynomial of degree $M - 1$ in $x$ satisfying:

1. **Odd $M = 2k + 1$ ($k \ge 1$):** $P_M(x) = E_k(x)^2 = \prod_{m=1}^k (x - \alpha_m)^2$, where $0 < \alpha_1 < \dots < \alpha_k < 4$ are the distinct roots $\alpha_m = 4\sin^2\bigl(\frac{(2m-1)\pi}{2M}\bigr) = 4\cos^2\bigl(\frac{(k+1-m)\pi}{M}\bigr)$. Moreover, $P_M(0) = 1$ and $P_M'(0) = -(M^2 - 1)/4$.
2. **Even $M = 2k + 2$ ($k \ge 0$):** $P_M(x) = x\, O_k(x)^2 = x \prod_{m=1}^k (x - \beta_m)^2$, where $0 < \beta_1 < \dots < \beta_k < 4$ are the distinct roots $\beta_m = 4\sin^2\bigl(\frac{m\pi}{M}\bigr) = 4\cos^2\bigl(\frac{(k+1-m)\pi}{M}\bigr)$ (with empty product $1$ when $M = 2$). Moreover, $P_M(0) = 0$ and $P_M'(0) = M^2/4 > 0$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.poly
label: PROVED
-->

*Proof of Lemma \ref{lem:poly}.* From $U_{M-1}(\cos\theta) = \sin(M\theta)/\sin\theta$ for $\theta \in (0, \pi)$, the $M - 1$ simple roots of $U_{M-1}(y)$ are $y_j = \cos(j\pi/M)$ for $1 \le j \le M - 1$. Squaring $t = 2y_j$ merges opposite pairs $y_j = -y_{M-j}$, yielding double roots in $x = 4\cos^2(j\pi/M)$ for $1 \le j \le \lfloor (M-1)/2 \rfloor$, plus a simple root $x = 0$ ($y_{M/2} = 0$) precisely when $M$ is even. Re-indexing $m = \lfloor (M+1)/2 \rfloor - j$ places the roots in strictly increasing order inside $(0, 4)$, and the leading coefficient of $U_{M-1}(t/2)$ is $1$ in $t$, so $P_M(x)$ is monic of degree $M - 1$.

At $x = 0$, evaluating (7) inductively gives $E_k(0) = (-1)^k$ and $O_k(0) = (-1)^k (k+1)$: indeed $E_{k+1}(0) = -E_k(0) = (-1)^{k+1}$ and $O_{k+1}(0) = (-1)^{k+1} - (-1)^k(k+1) = (-1)^{k+1}(k+2)$. Differentiating $E_{k+1}(x) = x O_k(x) - E_k(x)$ at $x = 0$ gives $E_{k+1}'(0) = O_k(0) - E_k'(0)$, whence $(-1)^k E_k'(0) = -k(k+1)/2$ by induction:
$$(-1)^{k+1} E_{k+1}'(0) = -(k+1) + (-1)^k E_k'(0) = -(k+1) - \frac{k(k+1)}{2} = -\frac{(k+1)(k+2)}{2}.$$
Hence for odd $M = 2k + 1$, $P_M(0) = E_k(0)^2 = 1$ and $P_M'(0) = 2 E_k(0) E_k'(0) = -k(k+1) = -(M^2 - 1)/4$. For even $M = 2k + 2$, $P_M(0) = 0$ and $P_M'(0) = O_k(0)^2 = (k+1)^2 = M^2/4$. $\square$

# Real-axis blockade for opposite real impurities {#sec.blockade}

We now prove Theorem \ref{thm:blockade} by combining the root localization of Lemma \ref{lem:poly} with monotonicity above the band edge $x = 4$.

*Proof of Theorem \ref{thm:blockade}.* Let $v_1 = -v_2 = v \in \mathbb{R}$, so $\sigma = -v^2 \le 0$. By Theorem \ref{thm:secular}, $\lambda \in \mathbb{R}$ is an eigenvalue of $H(g; v, -v)$ if and only if $x = \lambda^2 \ge 0$ satisfies
$$(x - 4 - v^2) P_M(x) = C. \tag{8}$$
By Lemma \ref{lem:poly}, every root of $P_M(x)$ lies in $[0, 4)$ and $P_M$ is monic of degree $M - 1 \ge 1$. Therefore:
1. $P_M(x) \ge 0$ for all $x \ge 0$ (since the only simple root is at $x = 0$ when $M$ is even, and all remaining roots in $(0, 4)$ have multiplicity $2$). Consequently, for any $x \in [0, 4 + v^2]$, we have $x - 4 - v^2 \le 0$ and $P_M(x) \ge 0$, so $(x - 4 - v^2) P_M(x) - C \le -C < 0$. Hence no real eigenvalue can lie in $[-\sqrt{4+v^2}, \sqrt{4+v^2}]$.
2. For $x \ge 4$, writing $P_M(x) = \prod_{i=1}^{M-1} (x - \rho_i)$ over the multiset of roots $\rho_i \in [0, 4)$ from Lemma \ref{lem:poly}, every factor $x - \rho_i$ is strictly positive and strictly increasing in $x$. Hence $P_M(x) > 0$ and $P_M$ is strictly increasing on $[4, \infty)$. Since $4 + v^2 \ge 4$, the function $f(x) := (x - 4 - v^2) P_M(x)$ is continuous on $[4 + v^2, \infty)$, satisfies $f(4 + v^2) = 0$, satisfies $f(x) \ge (x - 4 - v^2) P_M(4) \to +\infty$ as $x \to +\infty$, and is strictly increasing on $[4 + v^2, \infty)$ as the product of two positive strictly increasing functions on $(4 + v^2, \infty)$. By the intermediate value theorem, there exists a unique $x_0 \in (4 + v^2, \infty)$ such that $f(x_0) = C$. Moreover, $f'(x_0) = P_M(x_0) + (x_0 - 4 - v^2) P_M'(x_0) > 0$, so $x_0$ is a simple root of (8). Taking $\lambda = \pm\sqrt{x_0}$ gives precisely two simple real eigenvalues outside $[-\sqrt{4+v^2}, \sqrt{4+v^2}]$.

This completes the proof of the opposite-real blockade across all $M \ge 2$, $g > 0$, and $v \in \mathbb{R}$. $\square$

# Parity classification and open all-real window {#sec.parity}

## Reciprocal-polynomial strict convexity and angular lobe ordering {#sec.convex}

In the PT-symmetric gain-loss case $v_1 = -v_2 = i\gamma$ ($\gamma > 0$, $\sigma = \gamma^2$), real eigenvalues $\lambda \in \mathbb{R}$ correspond to roots $x = \lambda^2 \ge 0$ of $(x - 4 + \gamma^2) P_M(x) = C$. Since $C > 0$, $P_M(x) \ne 0$ at every root, so the condition is $\gamma^2 = H(x) = 4 - x + C/P_M(x)$ on $[0, \infty) \setminus Z(P_M)$. Two structural lemmas control $H(x)$ completely.

```{=latex}
\begin{lemma}[Strict convexity of $1/P$ on pole-free intervals]\label{lem:convex}
```

Let $P(x) = \prod_{i=1}^n (x - r_i)$ ($n \ge 1$) with real roots $r_1, \dots, r_n \in \mathbb{R}$. On every open interval $(a, b)$ disjoint from $\{r_1, \dots, r_n\}$ where $P(x) > 0$,
$$\left(\frac{1}{P}\right)''(x) = \frac{1}{P(x)}\left[ \left(\sum_{i=1}^n \frac{1}{x - r_i}\right)^2 + \sum_{i=1}^n \frac{1}{(x - r_i)^2} \right] > 0. \tag{9}$$
In particular, $H(x) = 4 - x + C/P_M(x)$ ($C > 0$) is strictly convex on every pole-free interval in $[0, \infty) \setminus Z(P_M)$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.convex
label: PROVED
-->

*Proof of Lemma \ref{lem:convex}.* Off $\{r_1, \dots, r_n\}$, the logarithmic derivative is $P'(x)/P(x) = \sum_{i=1}^n (x - r_i)^{-1}$, so
$$\left(\frac{1}{P}\right)'(x) = -\frac{1}{P(x)} \sum_{i=1}^n \frac{1}{x - r_i}.$$
Differentiating a second time by the product rule yields
$$\left(\frac{1}{P}\right)''(x) = \frac{1}{P(x)}\left(\sum_{i=1}^n \frac{1}{x - r_i}\right)^2 - \frac{1}{P(x)}\sum_{i=1}^n \frac{-1}{(x - r_i)^2},$$
which is (9). Since $n \ge 1$ and every term $(x - r_i)^{-2} > 0$, $(1/P)''(x) > 0$ whenever $P(x) > 0$. For $P = P_M$ ($M \ge 2$, degree $n = M - 1 \ge 1$), Lemma \ref{lem:poly} guarantees $P_M(x) > 0$ on $(0, \infty) \setminus Z(P_M)$ (and on $[0, \alpha_1)$ when $M$ is odd), so $H''(x) = C (1/P_M)''(x) > 0$ everywhere on each pole-free interval. $\square$

On the band interval $x \in [0, 4]$, parametrize $x = 4\cos^2\theta$ with $\theta \in [0, \pi/2]$ (so $\theta = 0$ corresponds to $x = 4$, and $\theta = \pi/2$ corresponds to $x = 0$). Using $4 - x = 4\sin^2\theta$ and $U_{M-1}(\cos\theta) = \sin(M\theta)/\sin\theta$, we obtain the angular representation
$$H(4\cos^2\theta) = \widetilde{H}(\theta) := \sin^2(\theta)\left(4 + \frac{C}{\sin^2(M\theta)}\right) \qquad \bigl(\theta \in (0, \pi/2], \ M\theta \notin \pi\mathbb{Z}\bigr). \tag{10}$$
In these coordinates, the poles of $H$ in $[0, 4]$ are $\theta_k = k\pi/M$ ($1 \le k \le \lfloor M/2 \rfloor$), so the bounded pole-free intervals of $H$ are:
- the $L_0$ full lobes $I_k^{(\theta)} := \bigl(\frac{k\pi}{M}, \frac{(k+1)\pi}{M}\bigr)$ for $1 \le k \le L_0$, where $L_0 = M/2 - 1$ for even $M$ and $L_0 = (M-3)/2$ for odd $M$;
- and, exclusively when $M = 2L + 1$ is odd ($L = (M-1)/2$), the final half-lobe $I_L^{(\theta)} := \bigl(\frac{L\pi}{M}, \frac{\pi}{2}\bigr]$, corresponding in $x$ to $[0, \alpha_1)$ where $\alpha_1 = 4\sin^2(\pi/(2M))$.

Shifting $\theta$ by $\pi/M$ toward $\pi/2$ preserves $\sin^2(M\theta)$ while strictly increasing $\sin^2\theta$, which orders the lobe minima as follows.

```{=latex}
\begin{lemma}[Angular translation and strict lobe ordering]\label{lem:lobe_order}
```

Let $M \ge 2$ and $C > 0$. For every $\theta \in (\pi/M, \pi/2]$ with $\sin(M\theta) \ne 0$,
$$\widetilde{H}(\theta - \pi/M) < \widetilde{H}(\theta). \tag{11}$$
Consequently, if $\gamma_{*,k}^2 := \inf_{\theta \in I_k^{(\theta)}} \widetilde{H}(\theta)$ denotes the minimum value on the $k$-th bounded lobe (ordered from outermost $k = 1$ to innermost), then $\gamma_{*,1}^2 < \gamma_{*,2}^2 < \dots < \gamma_{*,L_0}^2$ for all $M \ge 2$; and when $M = 2L + 1 \ge 5$ is odd, $\gamma_{*,L_0}^2 < \min_{[0, \alpha_1)} H \le 4 + C$.

```{=latex}
\end{lemma}
```

<!-- statement
id: lem.lobe_order
label: PROVED
-->

*Proof of Lemma \ref{lem:lobe_order}.* For $\theta \in (\pi/M, \pi/2]$, we have $0 < \theta - \pi/M < \theta \le \pi/2$. Because $\sin$ is strictly positive and strictly increasing on $(0, \pi/2]$, $0 < \sin^2(\theta - \pi/M) < \sin^2\theta$. Meanwhile, $\sin(M(\theta - \pi/M)) = \sin(M\theta - \pi) = -\sin(M\theta)$, so $\sin^2(M(\theta - \pi/M)) = \sin^2(M\theta) > 0$. Multiplying by $4 + C/\sin^2(M\theta) > 0$ yields (11).

Now let $\theta_* \in \overline{I_k^{(\theta)}}$ attain $\gamma_{*,k}^2$ for any $2 \le k \le L_0$ (or $k = L = L_0 + 1$ when $M \ge 5$ is odd; on a full lobe $\widetilde{H} \to +\infty$ at both ends so $\theta_* \in I_k^{(\theta)}$, while on the odd-$M$ half-lobe $\theta_* \in (L\pi/M, \pi/2]$). Since $k \ge 2$, in both cases $\theta_* - \pi/M$ lies strictly inside the preceding full lobe $I_{k-1}^{(\theta)}$: indeed, if $k = L$ with $M = 2L + 1 \ge 5$, then $\theta_* \le \pi/2$ implies $\theta_* - \pi/M \le \pi/2 - \pi/M = \frac{(2L-1)\pi}{2M} < \frac{L\pi}{M}$. Hence $\gamma_{*,k-1}^2 \le \widetilde{H}(\theta_* - \pi/M) < \widetilde{H}(\theta_*) = \gamma_{*,k}^2$, and for odd $M \ge 5$ also $\gamma_{*,L-1}^2 < \widetilde{H}(\pi/2) = 4 + C$. (Notice $M = 2$ has $L_0 = 0$ bounded lobes and $M = 3$ has $L_0 = 0$ full lobes prior to its single half-lobe.) $\square$

## Proof of Theorem \ref{thm:parity} and Proposition \ref{prop:thresholds} {#sec.parity_proof}

*Proof of Theorem \ref{thm:parity}.* We count the roots $x \in [0, \infty) \setminus Z(P_M)$ of $H(x) = \gamma^2$, noting that every strictly positive root $x > 0$ produces two distinct real eigenvalues $\pm\sqrt{x}$.

1. **Outermost interval $(r_{\max}, \infty)$:** Here $r_{\max} = 4\cos^2(\pi/M)$ for $M \ge 3$ and $r_{\max} = 0$ for $M = 2$. On $(r_{\max}, \infty)$, all factors $x - r_i$ of $P_M(x)$ are positive and strictly increasing, so $P_M(x) > 0$ and $P_M'(x) > 0$. Thus $H'(x) = -1 - C P_M'(x)/P_M(x)^2 < -1 < 0$. Since $H(x) \to +\infty$ as $x \to r_{\max}^+$ and $H(x) \to -\infty$ as $x \to +\infty$, the outermost interval contributes a unique simple root $x > r_{\max}$ (hence $2$ real eigenvalues) for every $\gamma > 0$.
2. **Full lobes $I_1^{(\theta)}, \dots, I_{L_0}^{(\theta)}$:** On each bounded pole-free interval $(a, b)$ corresponding to $I_k^{(\theta)}$, $H(x) \to +\infty$ as $x \to a^+$ and $x \to b^-$, and $H''(x) > 0$ by Lemma \ref{lem:convex}. Thus $H$ has a unique interior minimum $\gamma_{*,k}^2 = H(x_{*,k}) > 0$ where $H'(x_{*,k}) = 0$, is strictly decreasing on $(a, x_{*,k})$, and is strictly increasing on $(x_{*,k}, b)$. Consequently, the equation $H(x) = \gamma^2$ on $(a, b)$ has $0$ roots for $\gamma^2 < \gamma_{*,k}^2$, $1$ double root at $x_{*,k}$ for $\gamma^2 = \gamma_{*,k}^2$, and $2$ simple roots (adding $4$ real eigenvalues) for $\gamma^2 > \gamma_{*,k}^2$. By Lemma \ref{lem:lobe_order}, the thresholds satisfy $0 < \gamma_{*,1}^2 < \dots < \gamma_{*,L_0}^2$.
3. **Even $M = 2L$ ($L = M/2$):** Here $L_0 = M/2 - 1$, and by Lemma \ref{lem:poly}(2), $P_M(0) = 0$ with $P_M'(0) = M^2/4 > 0$. Thus $x = 0$ is a simple pole of $H(x)$ and cannot be a root of (3) since $C > 0$. As $\gamma^2$ increases through the $M/2 - 1$ ordered full-lobe thresholds, $n_{\mathrm{real}}(\gamma)$ increases monotonically from $2$ to $2 + 4(M/2 - 1) = 2M - 2$, with no subsequent loss and never reaching $2M$.
4. **Odd $M = 2L + 1$ ($L = (M-1)/2 \ge 1$):** Here $L_0 = (M-3)/2$ (with $L_0 = 0$ when $M = 3$), and the remaining interval is $[0, \alpha_1)$ with $\alpha_1 = 4\sin^2(\pi/(2M))$. By Lemma \ref{lem:poly}(1), $P_M(0) = 1$ and $P_M'(0) = -(M^2 - 1)/4$, giving
   $$H(0) = 4 + C, \qquad H'(0) = -1 - C \frac{P_M'(0)}{P_M(0)^2} = -1 + C\frac{M^2 - 1}{4}. \tag{12}$$
   By Lemma \ref{lem:convex}, $H''(x) > 0$ on $[0, \alpha_1)$ and $H(x) \to +\infty$ as $x \to \alpha_1^-$.
   - *Strong asymmetry ($C \ge 4/(M^2 - 1)$):* Equation (12) gives $H'(0) \ge 0$, so $H'(x) > 0$ for all $x \in (0, \alpha_1)$ by strict convexity. Hence $H$ maps $[0, \alpha_1)$ strictly monotonically onto $[4 + C, \infty)$, contributing $0$ positive roots for $\gamma^2 \le 4 + C$ and $1$ simple positive root (adding $2$ real eigenvalues) for $\gamma^2 > 4 + C$. Including the root $x = 0$ ($\lambda = 0$) of $F_{4+C}(x) = (x+C)P_M(x) - C$ at threshold $t = 4 + C$: when $C > 4/(M^2 - 1)$, $F_{4+C}'(0) = -H'(0) < 0$ makes $x = 0$ a simple root contributing one EP2 at $\lambda = 0$ ($\lambda^2$ factor, so $n_{\mathrm{real}}(\gamma) = 2M - 2$ at and above $4 + C$); exclusively at criticality $C = 4/(M^2 - 1)$, $F_{4+C}'(0) = 0$ and $F_{4+C}''(0) = -H''(0) < 0$ make $x = 0$ a double root contributing a single order-four block ($\lambda^4$ factor), briefly elevating the algebraic real count to $2M$ at $t = 4 + C$ alone before returning to $2M - 2$ for $t > 4 + C$ (matching Proposition \ref{prop:thresholds}(2)).
   - *Weak asymmetry ($C < 4/(M^2 - 1)$):* Equation (12) gives $H'(0) < 0$. Because $H'' > 0$ on $[0, \alpha_1)$ and $H(\alpha_1^-) = +\infty$, $H$ attains a unique interior minimum $\gamma_{*,L}^2 = H(x_{*,L}) < H(0) = 4 + C$ at a point $x_{*,L} \in (0, \alpha_1)$. Moreover, when $M \ge 5$, Lemma \ref{lem:lobe_order} gives $\gamma_{*,L-1}^2 < \gamma_{*,L}^2$. Thus for $\gamma^2 \in (\gamma_{*,L}^2, 4 + C)$, $H(x) = \gamma^2$ has $2$ simple roots in $(0, \alpha_1)$ (one on $(0, x_{*,L})$ and one on $(x_{*,L}, \alpha_1)$), yielding $2 + 4 \cdot \frac{M-3}{2} + 4 = 2M$ simple real eigenvalues across the strictly bounded open all-real window $(\gamma_{*,L}^2, 4 + C)$. At $\gamma^2 = 4 + C$, the lower root reaches $x = 0$ ($\lambda = 0$), and for all $\gamma^2 > 4 + C$, only $1$ root remains in $(0, \alpha_1)$, dropping the count permanently from $2M$ to $2M - 2$. $\square$

Figure \ref{fig:secular} illustrates the spectral function $H(x)$ on $[0, 4.4]$ across both parities ($M = 3, 4, 5$) and displays the open all-real window created by $H'(0) < 0$ in the odd-$M$ weak-asymmetry regime.

![Spectral function $H(x) = 4 - x + C/P_M(x)$ illustrating Theorem \ref{thm:parity}. Left: odd $M = 3$ ($L = 1$, $C_{\mathrm{crit}} = 1/2$) comparing weak asymmetry $C = 1/8$ (interior minimum $\gamma_{*,1}^2 \approx 3.945 < H(0) = 4.125$, shading the open all-real window) against strong asymmetry $C = 1$ ($H'(0) = +1 > 0$, strictly increasing on $0 \le x < 1$). Right: even $M = 4$ ($C = 1/5$, simple pole at $x = 0$) versus odd $M = 5$ ($C = 1/10 < 1/6$), showing strict ordering of lobe minima.\label{fig:secular}](figures/fig1_secular_lobe_dichotomy.png){width=96%}

<!-- audio-description
Figure 1 has two panels sharing a vertical axis H(x) = 4 - x + C/P_M(x) from 0 to 9.4 and horizontal axis x = lambda^2 from -0.08 to 4.4. Left panel (Odd M = 3, N = 6, C_crit = 1/2): a dotted vertical line marks the pole x_1 = 1. The solid blue curve (Weak C = 1/8 < 1/2) starts at (0, 4.125), dips to an interior minimum gamma_{*,1}^2 approx 3.945 near x = 0.37, and diverges at x = 1; a light-blue shaded horizontal band marks the open all-real window (gamma_{*,1}^2, 4+C). The dashed orange curve (Strong C = 1 > 1/2) starts at (0, 5) with positive slope H'(0) = +1 and rises monotonically to the pole at x = 1. Both curves cross down smoothly to zero near x = 4 on (1, infinity). Right panel (Even M = 4 vs Odd M = 5): the solid green curve (M = 4, C = 1/5) diverges at x = 0 and x = 2 with a single bounded lobe minimum near x = 1.4, while the dashed purple curve (M = 5, C = 1/10) is regular at x = 0 (value 4.1) and has ordered lobe minima rising toward x = 0.
-->

The resulting staircase transitions of $n_{\mathrm{real}}(\gamma)$ against $\gamma^2$ (sampled from $\gamma^2 = 0.05$ upward) and the complex-plane zero-energy collision at $\gamma^2 = 4 + C$ are shown in Figure \ref{fig:staircase}, contrasting even $M = 4$, odd $M = 3, 5$ weak asymmetry, and the constant $n_{\mathrm{real}} \equiv 2$ blockade for opposite real impurities.

![Left: real eigenvalue count $n_{\mathrm{real}}(\gamma)$ as a function of $\gamma^2$ across $0.05 \le \gamma^2 \le 5.5$ for odd $M = 5$ ($C = 1/20 < 1/6$, opening an all-real window at $2M = 10$ on $(\approx 3.9967, 4.05)$), even $M = 4$ ($C = 1/5$, saturating at $2M - 2 = 6$), odd $M = 3$ ($C = 1/8 < 1/2$, window at $6$ on $(\approx 3.945, 4.125)$ dropping to $4$), and opposite real impurities ($n_{\mathrm{real}} \equiv 2$). Right: complex-plane eigenvalue locus for $M = 3, C = 1/8$ as $\gamma^2$ varies from $0.1$ to $6.5$, highlighting the EP2 collision at $\lambda = 0$ ($\gamma^2 = 33/8$) and escape along the imaginary axis.\label{fig:staircase}](figures/fig2_parity_staircase_and_locus.png){width=96%}

<!-- audio-description
Figure 2 has two panels. Left panel: step plots of real eigenvalue count n_real(gamma) against gamma^2 from 0.05 to 5.5. A dotted gray line sits at constant n_real = 2 (real opposite impurities). The solid blue curve (Odd M = 5, C = 1/20) jumps 2 -> 6 -> 10 on the narrow plateau (approx 3.9967, 4.05) and then drops to 8. The dash-dot green curve (Even M = 4, C = 1/5) jumps 2 -> 6 near gamma^2 = 3 and stays at 6. The dashed orange curve (Odd M = 3, C = 1/8) jumps 2 -> 6 at gamma^2 approx 3.945 and drops to 4 at gamma^2 = 4.125. Right panel: scatter plot of complex eigenvalues in (Re lambda, Im lambda) for M = 3, C = 1/8 colored by gamma^2 in [0.1, 6.5], showing two complex-conjugate arcs pinching onto the real axis near Re lambda = +-0.608 and a zero-collision at the origin at gamma^2 = 33/8 sending two eigenvalues up and down the imaginary axis.
-->

The full two-parameter phase structure in $(C, \gamma^2)$ for $M = 3$ and $M = 5$ (computed analytically for $M = 3$ and numerically sampled for $M = 5$) is summarized in Figure \ref{fig:phase}, showing how the bounded all-real wedge closes sharply at the critical EP4 point $(C_{\mathrm{crit}}, 4 + C_{\mathrm{crit}})$.

![Phase diagrams in $(C, \gamma^2)$ for $M = 3$ (left, $L = 1$, $C_{\mathrm{crit}} = 1/2$, writing $\gamma_*^2 := \gamma_{*,1}^2$) and $M = 5$ (right, $L = 2$, $C_{\mathrm{crit}} = 1/6$). For $C < C_{\mathrm{crit}}$, the shaded blue wedge between the lower lobe-minimum curve $\gamma_{*,L}^2(C)$ and the upper collision line $\gamma^2 = 4 + C$ is the open all-real phase ($n_{\mathrm{real}} = 2M$). The two boundaries meet tangentially at the critical EP4 point $(C_{\mathrm{crit}}, 4 + C_{\mathrm{crit}})$, beyond which $n_{\mathrm{real}}$ never exceeds $2M - 2$.\label{fig:phase}](figures/fig3_phase_diagram.png){width=96%}

<!-- audio-description
Figure 3 has two panels showing phase diagrams in (C, gamma^2). Left panel (M = 3): C runs from 0 to 0.9 and gamma^2 from 2.9 to 5.05. Below the solid blue curve gamma_*^2(C) is light gray (n_real = 2); above the dashed orange line 4 + C is peach (n_real = 4); for C < 1/2, the curves bound a shaded blue wedge (all-real phase, n_real = 6) that pinches to a point at the orange dot EP4 (1/2, 9/2). Right panel (M = 5): C runs from 0 to 0.35 and gamma^2 from 1.2 to 4.55. The green curve gamma_{*,1}^2(C) separates n_real = 2 from n_real = 6; the blue curve gamma_{*,2}^2(C) and dashed orange line 4 + C enclose the shaded blue all-real wedge (n_real = 10) for C < 1/6, pinching off at EP4 (1/6, 25/6).
-->

To conclude the analytical study, we prove Proposition \ref{prop:thresholds}.

*Proof of Proposition \ref{prop:thresholds}.* Let $F_{t}(x) := (x - 4 + t) P_M(x) - C$ with $t = \gamma^2 > 0$, so $\det(\lambda I_{2M} - H) = F_{t}(\lambda^2)$. By Theorem \ref{thm:secular}, every eigenvalue has geometric multiplicity $1$, so the minimal polynomial of $H$ coincides with its characteristic polynomial and any eigenvalue of algebraic multiplicity $m \ge 2$ forms a single $m \times m$ Jordan block (an order-$m$ exceptional point).

1. At $t = \gamma_{*,k}^2$, $x_{*,k} > 0$ satisfies $H(x_{*,k}) = \gamma_{*,k}^2$, $H'(x_{*,k}) = 0$, and $H''(x_{*,k}) > 0$ by Lemma \ref{lem:convex}. Because $P_M(x_{*,k}) > 0$, $F_{t}(x) = P_M(x)(t - H(x))$ vanishes to order exactly $2$ at $x_{*,k}$. Since $x_{*,k} > 0$, $\lambda \mapsto \lambda^2$ has nonzero derivative $2\lambda$ at $\lambda = \pm\sqrt{x_{*,k}}$, so $\pm\sqrt{x_{*,k}}$ are two distinct real roots of algebraic multiplicity $2$ (each an EP2). Moreover, by Lemma \ref{lem:lobe_order}, $\gamma_{*,k}^2$ never coincides with another lobe minimum or with $4 + C$.
2. For odd $M = 2k + 1$ at $t = 4 + C$, write $F_{4+C}(x) = (x + C) P_M(x) - C$. Using Lemma \ref{lem:poly}(1), $F_{4+C}(0) = C P_M(0) - C = 0$ and
   $$F_{4+C}'(0) = P_M(0) + C P_M'(0) = 1 - C\frac{M^2 - 1}{4} = -H'(0).$$
   Furthermore, when $F_{4+C}'(0) = 0$ (criticality $C = 4/(M^2 - 1)$), differentiating $F_{4+C}(x) = P_M(x)(4 + C - H(x))$ twice at $x = 0$ gives $F_{4+C}''(0) = -P_M(0) H''(0) = -H''(0) < 0$ by Lemma \ref{lem:convex}. Thus if $C \ne 4/(M^2 - 1)$, $x = 0$ is a simple root of $F_{4+C}(x)$, making $\lambda = 0$ a root of $F_{4+C}(\lambda^2)$ of algebraic multiplicity $2$ (EP2); if $C = 4/(M^2 - 1)$, $x = 0$ is a double root of $F_{4+C}(x)$, making $\lambda = 0$ a root of $F_{4+C}(\lambda^2)$ of algebraic multiplicity $4$ with minimal polynomial divisible by $\lambda^4$ (EP4).
3. Finally, write $F_t(x) = 0$ as $x = 4 - t + C / P_M(x)$. As $t = \gamma^2 \to +\infty$, the $M - 1$ bounded roots in $x$ approach the $M - 1$ roots of $P_M(x)$ in $[0, 4)$ counted with multiplicity (for even $M$, the simple root near $x = 0$ lies at $x = \frac{4C}{M^2 t}(1 + O(t^{-1})) > 0$; for odd $M$, the simple root in $(0, \alpha_1)$ approaches $\alpha_1^-$; and each pair of roots near a double zero of $P_M$ splits symmetrically by Taylor expansion into two positive roots). Thus $M - 1$ roots lie in $(0, \infty)$ for all large $\gamma$, yielding $2M - 2$ real eigenvalues. Let $c_{M-2}$ denote the subleading coefficient of $P_M(x) = x^{M-1} + c_{M-2}x^{M-2} + \dots$; by Vieta's theorem on the degree-$M$ monic polynomial $F_t(x) = x^M + (t - 4 + c_{M-2})x^{M-1} + \dots$, the sum of all $M$ roots in $x$ equals $4 - t - c_{M-2}$, while the $M - 1$ bounded roots sum to $-c_{M-2} + o(1)$. Hence the remaining $M$-th root is real and satisfies $x_- = 4 - t + \delta$ with $\delta = o(1)$, and therefore $\delta = C / P_M(4 - t + \delta) = O(t^{-(M-1)}) = O(\gamma^{-2M+2})$ since $P_M$ is monic of degree $M - 1 \ge 1$. For every $M \ge 2$, taking $\lambda_{\pm} = \pm i \sqrt{\gamma^2 - 4 + O(\gamma^{-2M+2})}$ yields $\lambda_{\pm}(\gamma) = \pm i\gamma \mp 2i/\gamma + O(\gamma^{-3})$.

This establishes all threshold multiplicities, Jordan block orders, and asymptotic escapes. $\square$

# Formal verification and exact certification {#sec.cert}

## Lean 4 formalization and kernel check {#sec.lean}

Core algebraic identities, strict convexity of $1/P$ for real-root polynomials on pole-free intervals where $P > 0$, abstract real-impurity blockade estimates, angular lobe-translation inequalities, zero-endpoint derivative formulas, and concrete $M = 3$ witnesses are formalized in Lean 4 (`v4.36.0`, Mathlib `v4.36.0`) inside `lean/` across six proof modules audited by the Lean axiom checker and external kernel verifier, with 14 representative statements matched in a compact challenge file. Specifically, the Lean modules cover:

- **Chebyshev and Schur algebra:** the Chebyshev Pell identity, the real-parameter $2 \times 2$ Schur secular identity, trigonometric identities, the angular translation formula, and equivalence of the even/odd polynomial recurrence with $U_{M-1}(\lambda/2)^2$.
- **Reciprocal convexity ($P > 0$):** positivity of $(1/P)''(x)$ and strict convexity of $4 - x + C/P(x)$ on every open pole-free interval where a supplied real-root polynomial satisfies $P(x) > 0$.
- **Real-impurity blockade:** root exclusion on $[0, 4 + v^2]$, strict monotonicity on $[4 + v^2, \infty)$, and the exact two-root blockade under explicit positivity and monotonicity hypotheses for $P$.
- **Angular ordering and endpoints:** strict decrease of $\widetilde{H}$ under $\theta \mapsto \theta - \pi/M$ on $(\pi/M, \pi/2]$ with $\sin(M\theta) \ne 0$, together with the exact zero-endpoint values and derivatives ($P_M(0)$, $P_M'(0)$, and, for odd $M \ge 3$, $H'(0) < 0 \iff C < 4/(M^2 - 1)$).
- **Concrete $M = 3$ witnesses:** three distinct positive $x$-roots at $C = 1/8, \gamma^2 = 65/16$, root localization to $(0, 1) \cup (1, \infty)$ at $\gamma^2 = 5$, and exact factorization $x^2(x - 3/2)$ at critical coupling $C = 1/2, \gamma^2 = 9/2$.

All 23 audited declarations compile with zero holes and only the three standard Lean axioms `[propext, Classical.choice, Quot.sound]`; module-by-module inventories appear in `README.md` and `PROVENANCE.md`. The Lean trust boundary is explicit: the matrix-to-Schur determinant reduction and one-dimensional kernel bound (Theorem \ref{thm:secular} matrix step, Lemma \ref{lem:tridiag}, and complex parameters $\lambda, v_1, v_2 \in \mathbb{C}$), the general-$M$ root factorization of $P_M(x)$ (Lemma \ref{lem:poly}) discharging the abstract hypotheses of the convexity and blockade modules, lobe-minimum attainment and root counting across thresholds for Theorem \ref{thm:parity} (including branch uniqueness at $\gamma^2 = 5$ and strong-asymmetry saturation), and the Jordan minimal-polynomial and Puiseux asymptotics of Proposition \ref{prop:thresholds} are proved analytically in Sections \ref{sec.secular} through \ref{sec.parity_proof}, cross-checked numerically, and supplemented on sampled rational cases up to $M = 7$ by exact Sturm arithmetic.

## Zero-libm C99 exact Sturm certifier and Python checks {#sec.c99}

As an independent exact-arithmetic witness, the C99 Sturm certifier in `code/` implements a zero-`libm`, zero-floating-point, 2048-bit signed integer (`64 x 32`-bit limbs) exact polynomial Sturm-sequence root counter on $(0, \infty)$ with primitive greatest-common-divisor reduction, trailing-zero multiplicity counting at $x = 0$, and square-free checks. Compiled with `-std=c99 -Wall -Wextra -Werror -ffp-contract=off -mno-fma -fno-builtin`, it produces zero FMA instructions (`objdump`) and byte-identical output across optimization levels (`-O0`, `-O2`) and sanitizers on both GCC 13.3.0 and GCC 15.2.0 (`results/`). It certifies distinct positive $x$-root counts, zero-root multiplicities, and square-free degrees on 31 sampled rational configurations (32 Sturm checks, including the extra blockade check on $x > 4 + v^2$; algebraic eigenvalue multiplicities at degenerate thresholds are distinguished in Remark \ref{rem:threshold_counts}) across $M \in \{2, 3, 4, 5, 6, 7\}$ plus 1 intact control and 4 paired sabotage mutants; general factorization, matrix kernels, Jordan block structure, and asymptotics are verified separately in prose and Python checks.

Additionally, the pure-Python verification suite in `code/` (using NumPy, SymPy, and 50-digit `mpmath`, with zero SciPy dependency) cross-checks the $2M \times 2M$ matrix determinant and 1D eigenspaces for $M = 2$ to $10$, 135 opposite-real blockade configurations ($v \in [0, 30]$) with 50-digit roots, even/odd PT transitions up to $M = 10$, exact critical EP4 $x^2$ divisibility ($M = 3, 5, 7$) and gauged-matrix Jordan nullities `[1, 2, 3, 4, 4]` ($M = 3, 5$), and the $M = 3, C = 1/8$ open window thresholds alongside $g = 10^{-4}$ and $M = 10$ boundary cases. Table \ref{tab:checks} summarizes all verification suites.

| Suite | Scope verified | Outcome |
|:--|:--|:--|
| Lean 4 + external kernel | 23 theorems, 6 modules (`v4.36.0`) | 0 `sorry`, standard axioms$^*$ |
| C99 exact Sturm (`code/`) | 31 configs (32 checks, $M = 2$ to $7$) + 4 mutants | 0 failures, `FMA=0`, `-O0 == -O2` |
| Python suite (`code/`) | $M = 2$ to $10$ det, rank, 135 blockade, EP4 Jordan | 5/5 suites pass, rel err $< 10^{-12}$ |

: Summary of formal Lean 4, zero-libm C99 Sturm, and numerical verification suites ($^*$verified `[propext, Classical.choice, Quot.sound]` across all 23 audited declarations and external kernel checks, with 14 representative statements matched in the Lean challenge check).\label{tab:checks}

Every check in Table \ref{tab:checks} runs reproducibly from the archived repository without discrepancy.

# Concluding remarks {#sec.concluding}

We have completely classified the real spectrum of the $2M$-site periodic Hatano-Nelson ring ($M \ge 2$, $g > 0$) with two zero-sum antipodal impurities across all $\sigma = v_1 v_2 \in \mathbb{C}$ (no real eigenvalues exist for non-real $\sigma$). Continuing the real-flux Hermitian-hopping secular equation of Jin and Song [JS16] to imaginary Hatano-Nelson flux $\Phi = 2iMg$ replaces the bounded nonnegative flux term $+\sin^2(\Phi/2)$ by $-C/4 = -\sinh^2(Mg) < 0$. Under opposite real impurities ($\sigma = -v^2 \le 0$), that sign forces a permanent real-axis blockade leaving precisely two simple real eigenvalues $\pm\sqrt{x_0}$ with $x_0 > 4 + v^2$ for all $v \in \mathbb{R}$. Under PT-symmetric gain and loss ($\sigma = \gamma^2 > 0$), reciprocal strict convexity $(1/P_M)'' > 0$ and the parity of $P_M$ near $x = 0$ govern real-spectrum restoration: for $M = 2$ one always has $n_{\mathrm{real}}(\gamma) \equiv 2$, and for even $M \ge 4$ the zero-energy pole enforces a monotonic staircase $2 \to 6 \to \dots \to 2M - 2$ never reaching $2M$; for odd $M \ge 3$, $H(0) = 4 + C$ is finite, so $n_{\mathrm{real}}$ climbs monotonically to $2M - 2$ for $C > 4/(M^2 - 1)$ (reaching $2M$ only at the isolated critical EP4 point $C = 4/(M^2 - 1), \gamma^2 = 4 + C$), whereas for $C < 4/(M^2 - 1)$ a negative slope $H'(0) < 0$ creates a strictly bounded open all-real window $(\gamma_{*,L}^2, 4 + C)$ of $2M$ simple real eigenvalues terminating in an EP2 collision $2M \to 2M - 2$ at $\gamma^2 = 4 + C$. Non-antipodal impurities, odd ring lengths, and nonzero total potential $v_1 + v_2 \ne 0$ lie outside the scope proved here.

# Code and data {#sec.code}

This archive contains the Lean 4 formalization (`lean/`), the zero-libm C99 Sturm certifier, Python verification suite, and figure generator (`code/`), archived logs (`results/`), figures (`figures/`), and the companion introduction (`intro/`). Scripts use Python 3 (`numpy`, `sympy`, `mpmath`, `matplotlib`): `make check` runs Python checks, `make c99` runs the C99 Sturm certifier, `make figures` redraws all figures, `make pdf` compiles the PDFs, and `make lean` builds Lean (`elan`). The code and data are archived at https://github.com/mik-tf/antipodal-hatano-nelson-parity-all-real-window (DOI: 10.5281/zenodo.25822577).

# Acknowledgements {#sec.ack .unnumbered}

We are grateful to Liang Jin and Zhi Song, whose transfer-matrix secular analysis in *Parity-time symmetry under magnetic flux*, *Phys. Rev. A* **93** (2016), 062110 [JS16], is the starting point of this work.

# Use of AI {#sec.ai .unnumbered}

Gemini (Google) and ChatGPT (OpenAI) were used in December 2026, under the author's direction, for exploratory computation, derivations, code, checks, literature search and drafting.

# References {#sec.refs .unnumbered}

- **[BB98]** C. M. Bender, S. Boettcher, *Real spectra in non-Hermitian Hamiltonians having PT symmetry*, Phys. Rev. Lett. **80** (1998), no. 24, 5243-5246, doi:10.1103/PhysRevLett.80.5243, arXiv:physics/9712001.
- **[HN96]** N. Hatano, D. R. Nelson, *Localization transitions in non-Hermitian quantum mechanics*, Phys. Rev. Lett. **77** (1996), no. 3, 570-573, doi:10.1103/PhysRevLett.77.570, arXiv:cond-mat/9603165.
- **[HN97]** N. Hatano, D. R. Nelson, *Vortex pinning and non-Hermitian quantum mechanics*, Phys. Rev. B **56** (1997), no. 14, 8651-8673, doi:10.1103/PhysRevB.56.8651, arXiv:cond-mat/9705290.
- **[HN98]** N. Hatano, D. R. Nelson, *Non-Hermitian delocalization and eigenfunctions*, Phys. Rev. B **58** (1998), no. 13, 8384-8390, doi:10.1103/PhysRevB.58.8384, arXiv:cond-mat/9805195.
- **[JS16]** L. Jin, Z. Song, *Parity-time symmetry under magnetic flux*, Phys. Rev. A **93** (2016), no. 6, 062110, doi:10.1103/PhysRevA.93.062110, arXiv:1605.08953.
