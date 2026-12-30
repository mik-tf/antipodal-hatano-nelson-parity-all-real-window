#!/usr/bin/env python3
"""
Generate publication-quality figures for:
  "Complete Real-Spectrum Classification, Parity Dichotomy, and Open All-Real
   Window in the Two-Antipodal-Impurity Hatano-Nelson Ring"

Uses ONLY numpy + matplotlib (ZERO scipy dependency).
"""

import math
import os
import numpy as np
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

OUT_DIR = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "figures")
os.makedirs(OUT_DIR, exist_ok=True)

plt.rcParams.update({
    "font.family": "serif",
    "font.size": 10,
    "axes.titlesize": 11,
    "axes.labelsize": 10,
    "legend.fontsize": 8.5,
    "xtick.labelsize": 9,
    "ytick.labelsize": 9,
    "figure.dpi": 300,
    "axes.spines.top": False,
    "axes.spines.right": False,
})

# Okabe-Ito colorblind-safe palette
C_BLUE = "#0072B2"
C_ORANGE = "#D55E00"
C_GREEN = "#009E73"
C_PURPLE = "#CC79A7"
C_SKY = "#56B4E9"
C_GRAY = "#4D4D4D"


def chebP_eval(M, x):
    """Evaluate P_M(x) = U_{M-1}(sqrt(x)/2)^2 via coupled polynomial recurrence."""
    if M == 1:
        return np.ones_like(x, dtype=float)
    E = np.ones_like(x, dtype=float)
    O = np.ones_like(x, dtype=float)
    if M % 2 == 1:
        K = (M - 1) // 2
        for _ in range(K):
            E_next = x * O - E
            O_next = E_next - O
            E, O = E_next, O_next
        return E * E
    else:
        K = (M - 2) // 2
        for _ in range(K):
            E_next = x * O - E
            O_next = E_next - O
            E, O = E_next, O_next
        return x * (O * O)


def H_curve(M, C, x):
    P = chebP_eval(M, x)
    with np.errstate(divide="ignore", invalid="ignore"):
        val = 4.0 - x + C / P
    return val


def build_hn_matrix(M, g, v1, v2):
    N = 2 * M
    H = np.zeros((N, N), dtype=np.complex128)
    eg_m = math.exp(-g)
    eg_p = math.exp(g)
    for j in range(N):
        H[j, (j + 1) % N] = eg_m
        H[(j + 1) % N, j] = eg_p
    H[0, 0] = v1
    H[M, M] = v2
    return H


def make_fig1():
    """Figure 1: Spectral function H(x) showing parity dichotomy and open all-real window."""
    fig, axes = plt.subplots(1, 2, figsize=(10.6, 4.2), sharey=True)

    # Left panel: Odd M=3 (weak C=1/8 vs strong C=1)
    ax = axes[0]
    C_weak = 0.125
    C_strong = 1.0
    gam_star_sq = 3.0 + 1.5 * (2.0 * C_weak) ** (1.0 / 3.0)
    x_star = 1.0 - (2.0 * C_weak) ** (1.0 / 3.0)

    xL = np.linspace(0.0, 0.94, 500)
    xR = np.linspace(1.06, 4.5, 500)
    for xx in (xL, xR):
        ax.plot(xx, H_curve(3, C_weak, xx), color=C_BLUE, lw=2.0,
                label=r"Weak $C=1/8 < 1/2$" if xx is xL else None)
        ax.plot(xx, H_curve(3, C_strong, xx), color=C_ORANGE, lw=1.8, ls="--",
                label=r"Strong $C=1 > 1/2$" if xx is xL else None)

    ax.axvline(1.0, color=C_GRAY, ls=":", lw=1.1, label=r"Pole $x_1 = 1$")
    ax.axhspan(gam_star_sq, 4.0 + C_weak, color=C_SKY, alpha=0.25,
               label=r"All-real window $(\gamma_{*,1}^2,\, 4+C)$")
    ax.axhline(4.0 + C_weak, color=C_BLUE, ls="-.", lw=0.9, alpha=0.8)
    ax.axhline(gam_star_sq, color=C_BLUE, ls=":", lw=0.9, alpha=0.8)

    ax.plot([0.0], [4.0 + C_weak], "o", color=C_BLUE, ms=5)
    ax.plot([x_star], [gam_star_sq], "s", color=C_BLUE, ms=5)
    ax.plot([0.0], [4.0 + C_strong], "o", color=C_ORANGE, ms=5)

    ax.annotate(r"$(0,\,4+C)$", xy=(0.0, 4.125), xytext=(0.14, 4.62),
                arrowprops=dict(arrowstyle="->", color=C_BLUE, lw=0.9),
                fontsize=8.5, color=C_BLUE)
    ax.annotate(r"$\gamma_{*,1}^2 \approx 3.945$", xy=(x_star, gam_star_sq), xytext=(0.14, 2.75),
                arrowprops=dict(arrowstyle="->", color=C_BLUE, lw=0.9),
                fontsize=8.5, color=C_BLUE)
    ax.annotate(r"$H'(0)=+1$", xy=(0.0, 5.0), xytext=(-0.05, 8.25),
                arrowprops=dict(arrowstyle="->", color=C_ORANGE, lw=0.9),
                fontsize=8.2, color=C_ORANGE)

    ax.set_title(r"Odd $M = 3$ ($N = 6$, $C_{\mathrm{crit}} = 1/2$)")
    ax.set_xlabel(r"$x = \lambda^2$")
    ax.set_ylabel(r"$H(x) = 4 - x + C/P_M(x)$")
    ax.set_xlim(-0.08, 4.4)
    ax.set_ylim(0.0, 9.4)
    ax.legend(loc="upper right", frameon=True, framealpha=0.94)

    # Right panel: Even M=4 (C=1/5) vs Odd M=5 (C=1/10)
    ax2 = axes[1]
    x4_a = np.linspace(0.006, 1.97, 800)
    x4_b = np.linspace(2.03, 4.5, 800)
    for xx in (x4_a, x4_b):
        ax2.plot(xx, H_curve(4, 0.2, xx), color=C_GREEN, lw=2.0,
                 label=r"$M=4$, $C=1/5$" if xx is x4_a else None)

    a1_5 = (3.0 - math.sqrt(5.0)) / 2.0
    a2_5 = (3.0 + math.sqrt(5.0)) / 2.0
    x5_a = np.linspace(0.0, a1_5 - 0.015, 600)
    x5_b = np.linspace(a1_5 + 0.015, a2_5 - 0.015, 800)
    x5_c = np.linspace(a2_5 + 0.015, 4.5, 600)
    for xx in (x5_a, x5_b, x5_c):
        ax2.plot(xx, H_curve(5, 0.1, xx), color=C_PURPLE, lw=1.8, ls="--",
                 label=r"$M=5$, $C=1/10$" if xx is x5_a else None)

    ax2.axvline(0.0, color=C_GREEN, ls=":", lw=1.0, alpha=0.8)
    ax2.axvline(2.0, color=C_GREEN, ls=":", lw=0.9, alpha=0.5)
    ax2.plot([0.0], [4.1], "o", color=C_PURPLE, ms=5)
    # Grid-estimated minima for M=5, C=1/10 (computed via grid search on H_curve)
    xg1 = np.linspace(a1_5 + 0.05, a2_5 - 0.05, 5000)
    yg1 = H_curve(5, 0.1, xg1)
    idx1 = int(np.argmin(yg1))
    xg2 = np.linspace(0.001, a1_5 - 0.02, 5000)
    yg2 = H_curve(5, 0.1, xg2)
    idx2 = int(np.argmin(yg2))
    ax2.plot([xg1[idx1], xg2[idx2]], [yg1[idx1], yg2[idx2]], "s", color=C_PURPLE, ms=4.5)
    ax2.annotate(r"Pole at $x=0$ (even $M$)", xy=(0.0, 7.6), xytext=(0.56, 7.95),
                 arrowprops=dict(arrowstyle="->", color=C_GREEN, lw=0.9),
                 fontsize=8.5, color=C_GREEN)
    ax2.annotate(r"Ordered $M=5$ minima", xy=(xg1[idx1], yg1[idx1]), xytext=(0.45, 0.55),
                 arrowprops=dict(arrowstyle="->", color=C_PURPLE, lw=0.9),
                 fontsize=8.5, color=C_PURPLE)
    ax2.annotate("", xy=(xg2[idx2], yg2[idx2]), xytext=(0.45, 0.72),
                 arrowprops=dict(arrowstyle="->", color=C_PURPLE, lw=0.9, ls="--"))

    ax2.set_title(r"Even $M = 4$ (pole at $0$) vs. Odd $M = 5$")
    ax2.set_xlabel(r"$x = \lambda^2$")
    ax2.set_xlim(-0.08, 4.4)
    ax2.legend(loc="upper right", frameon=True, framealpha=0.95)

    fig.tight_layout()
    fig.savefig(os.path.join(OUT_DIR, "fig1_secular_lobe_dichotomy.png"), dpi=300)
    fig.savefig(os.path.join(OUT_DIR, "fig1_secular_lobe_dichotomy.pdf"))
    plt.close(fig)


def make_fig2():
    """Figure 2: Real-eigenvalue staircase n_real(gamma^2) and M=3 eigenvalue locus."""
    fig, axes = plt.subplots(1, 2, figsize=(10.6, 4.1))

    # Dense grid around [3.8, 4.3] so open all-real plateaus are crisp
    gam2_grid = np.unique(np.concatenate([
        np.linspace(0.05, 3.85, 250),
        np.linspace(3.85, 4.20, 700),
        np.linspace(4.20, 5.50, 200),
    ]))

    def sweep_counts(M, C, grid):
        g = math.asinh(math.sqrt(C / 4.0)) / M
        counts = []
        for g2 in grid:
            H = build_hn_matrix(M, g, 1j * math.sqrt(g2), -1j * math.sqrt(g2))
            ev = np.linalg.eigvals(H)
            counts.append(int(np.sum(np.abs(np.imag(ev)) < 1e-6)))
        return np.array(counts)

    ax = axes[0]
    c_m3_w = sweep_counts(3, 0.125, gam2_grid)
    c_m4 = sweep_counts(4, 0.2, gam2_grid)
    c_m5_w = sweep_counts(5, 0.05, gam2_grid)

    # Compute M=5, C=1/20 half-lobe minimum numerically via fine grid
    a1_5w = (3.0 - math.sqrt(5.0)) / 2.0
    x5w = np.linspace(1e-4, a1_5w - 0.02, 20000)
    gam2_m5_min = float(np.min(H_curve(5, 0.05, x5w)))

    ax.step(gam2_grid, c_m5_w, where="mid", color=C_BLUE, lw=2.0,
            label=r"Odd $M=5$, $C=1/20 < 1/6$ (window to $10$)")
    ax.step(gam2_grid, c_m4, where="mid", color=C_GREEN, lw=1.8, ls="-.",
            label=r"Even $M=4$, $C=1/5$ (max $6 < 8$)")
    ax.step(gam2_grid, c_m3_w, where="mid", color=C_ORANGE, lw=1.8, ls="--",
            label=r"Odd $M=3$, $C=1/8 < 1/2$ (window to $6$)")

    ax.axhline(2, color=C_GRAY, ls=":", lw=1.1,
               label=r"Real impurities $v_1=-v_2=v$ ($n_{\mathrm{real}}\equiv 2$)")
    ax.annotate(rf"$M=5$ window $({{\approx}}{gam2_m5_min:.4f}, 4.05)$", xy=(4.02, 10.0), xytext=(2.05, 10.75),
                arrowprops=dict(arrowstyle="->", color=C_BLUE, lw=0.9),
                fontsize=8.5, color=C_BLUE)
    ax.annotate(r"$M=3$ window $({\approx}3.945, 4.125)$", xy=(4.04, 6.0), xytext=(1.62, 7.65),
                arrowprops=dict(arrowstyle="->", color=C_ORANGE, lw=0.9),
                fontsize=8.5, color=C_ORANGE)

    ax.set_title(r"Real Eigenvalue Count $n_{\mathrm{real}}(\gamma)$ vs. $\gamma^2$")
    ax.set_xlabel(r"$\gamma^2$")
    ax.set_ylabel(r"$n_{\mathrm{real}}(\gamma)$")
    ax.set_xlim(0.0, 5.5)
    ax.set_ylim(0.5, 15.2)
    ax.set_yticks([2, 4, 6, 8, 10])
    ax.legend(loc="upper left", frameon=True, framealpha=0.95, fontsize=7.8)

    # Right panel: Complex-plane eigenvalue trajectories for M=3, C=1/8
    ax2 = axes[1]
    g3 = math.asinh(math.sqrt(1.0 / 32.0)) / 3.0
    gam2_traj = np.linspace(0.1, 6.5, 650)
    re_pts, im_pts, col_pts = [], [], []
    for g2 in gam2_traj:
        H = build_hn_matrix(3, g3, 1j * math.sqrt(g2), -1j * math.sqrt(g2))
        ev = np.linalg.eigvals(H)
        re_pts.extend(np.real(ev))
        im_pts.extend(np.imag(ev))
        col_pts.extend([g2] * len(ev))
    sc = ax2.scatter(re_pts, im_pts, c=col_pts, cmap="viridis", s=5, alpha=0.75)
    cbar = fig.colorbar(sc, ax=ax2, pad=0.02)
    cbar.set_label(r"$\gamma^2$")
    ax2.axhline(0.0, color=C_GRAY, lw=0.8, alpha=0.5)
    ax2.axvline(0.0, color=C_GRAY, lw=0.8, alpha=0.5)
    ax2.annotate(r"EP2 collision at $\lambda=0$" "\n" r"($\gamma^2 = 4+C = 33/8$)",
                 xy=(0.0, 0.0), xytext=(0.45, 0.92),
                 arrowprops=dict(arrowstyle="->", color=C_ORANGE, lw=0.9),
                 fontsize=8.5, color=C_ORANGE)

    ax2.set_title(r"Eigenvalue Locus ($M=3$, $C=1/8$, $\gamma^2 \in [0.1, 6.5]$)")
    ax2.set_xlabel(r"$\mathrm{Re}\,\lambda$")
    ax2.set_ylabel(r"$\mathrm{Im}\,\lambda$")
    ax2.set_xlim(-2.2, 2.2)
    ax2.set_ylim(-1.6, 1.6)

    fig.tight_layout()
    fig.savefig(os.path.join(OUT_DIR, "fig2_parity_staircase_and_locus.png"), dpi=300)
    fig.savefig(os.path.join(OUT_DIR, "fig2_parity_staircase_and_locus.pdf"))
    plt.close(fig)


def make_fig3():
    """Figure 3: (C, gamma^2) phase diagram for M=3 and M=5 showing the bounded all-real wedge."""
    fig, axes = plt.subplots(1, 2, figsize=(10.6, 4.7))

    # M = 3: C_crit = 1/2; H(x_*) = 3 + (3/2) * (2 C)^(1/3) for C < 1/2, and 4 + C for C >= 1/2
    ax = axes[0]
    C_grid = np.linspace(0.001, 0.9, 500)
    gam_star = np.array([
        3.0 + 1.5 * (2.0 * c) ** (1.0 / 3.0) if c < 0.5 else 4.0 + c
        for c in C_grid
    ])
    top_line = 4.0 + C_grid
    ax.fill_between(C_grid, gam_star, top_line, where=(C_grid < 0.5),
                    color=C_SKY, alpha=0.40, label=r"All-real phase ($n_{\mathrm{real}}=6$)")
    ax.fill_between(C_grid, 0.0, gam_star, color="#EEEEEE", alpha=0.75, label=r"$n_{\mathrm{real}}=2$")
    ax.fill_between(C_grid, top_line, 5.2, color="#FCE8D5", alpha=0.65, label=r"$n_{\mathrm{real}}=4$")
    ax.plot(C_grid, gam_star, color=C_BLUE, lw=2.0, label=r"Lower boundary $\gamma_*^2(C)$")
    ax.plot(C_grid, top_line, color=C_ORANGE, lw=1.8, ls="--", label=r"Upper edge $4+C$")
    ax.plot([0.5], [4.5], "o", color=C_ORANGE, ms=6, zorder=5)
    ax.annotate(r"EP4 $(C_{\mathrm{crit}}=1/2,\, 9/2)$", xy=(0.5, 4.5), xytext=(0.48, 3.92),
                arrowprops=dict(arrowstyle="->", color=C_ORANGE, lw=0.9),
                fontsize=8.5, color=C_ORANGE)
    ax.set_title(r"$M = 3$ Phase Diagram in $(C, \gamma^2)$")
    ax.set_xlabel(r"$C = 4\sinh^2(3g)$")
    ax.set_ylabel(r"$\gamma^2$")
    ax.set_xlim(0.0, 0.9)
    ax.set_ylim(2.9, 5.05)
    ax.legend(loc="upper center", bbox_to_anchor=(0.5, -0.18), ncol=2, frameon=True, framealpha=0.96, fontsize=7.8)

    # M = 5: C_crit = 1/6
    ax2 = axes[1]
    C5 = np.linspace(0.001, 0.35, 350)
    th1 = np.linspace(math.pi / 5 + 1e-4, 2 * math.pi / 5 - 1e-4, 2000)
    th2 = np.linspace(2 * math.pi / 5 + 1e-4, math.pi / 2, 2000)
    s1_sq = np.sin(th1) ** 2
    s1_5_sq = np.sin(5 * th1) ** 2
    s2_sq = np.sin(th2) ** 2
    s2_5_sq = np.sin(5 * th2) ** 2

    g1_curve = np.array([np.min(s1_sq * (4.0 + c / s1_5_sq)) for c in C5])
    g2_curve = np.array([np.min(s2_sq * (4.0 + c / s2_5_sq)) for c in C5])
    top5 = 4.0 + C5

    ax2.fill_between(C5, g2_curve, top5, where=(C5 < 1.0 / 6.0),
                     color=C_SKY, alpha=0.45, label=r"All-real phase ($n_{\mathrm{real}}=10$)")
    ax2.fill_between(C5, 1.0, g1_curve, color="#EEEEEE", alpha=0.75, label=r"$n_{\mathrm{real}}=2$")
    ax2.fill_between(C5, g1_curve, g2_curve, color="#E8F5E9", alpha=0.75, label=r"$n_{\mathrm{real}}=6$")
    ax2.fill_between(C5, top5, 4.6, color="#FCE8D5", alpha=0.65, label=r"$n_{\mathrm{real}}=8$")
    ax2.plot(C5, g1_curve, color=C_GREEN, lw=1.8, label=r"Full-lobe $\gamma_{*,1}^2(C)$")
    ax2.plot(C5, g2_curve, color=C_BLUE, lw=2.0, label=r"Half-lobe $\gamma_{*,2}^2(C)$")
    ax2.plot(C5, top5, color=C_ORANGE, lw=1.8, ls="--", label=r"Upper edge $4+C$")
    ax2.plot([1.0 / 6.0], [4.0 + 1.0 / 6.0], "o", color=C_ORANGE, ms=6, zorder=5)
    ax2.annotate(r"EP4 $(1/6,\, 25/6)$", xy=(1.0 / 6.0, 4.0 + 1.0 / 6.0), xytext=(0.03, 3.38),
                 arrowprops=dict(arrowstyle="->", color=C_ORANGE, lw=0.9),
                 fontsize=8.5, color=C_ORANGE)

    ax2.set_title(r"$M = 5$ Phase Diagram in $(C, \gamma^2)$")
    ax2.set_xlabel(r"$C = 4\sinh^2(5g)$")
    ax2.set_ylabel(r"$\gamma^2$")
    ax2.set_xlim(0.0, 0.35)
    ax2.set_ylim(1.2, 4.55)
    ax2.legend(loc="upper center", bbox_to_anchor=(0.5, -0.18), ncol=3, frameon=True, framealpha=0.96, fontsize=7.5)

    fig.tight_layout()
    fig.savefig(os.path.join(OUT_DIR, "fig3_phase_diagram.png"), dpi=300)
    fig.savefig(os.path.join(OUT_DIR, "fig3_phase_diagram.pdf"))
    plt.close(fig)


if __name__ == "__main__":
    make_fig1()
    make_fig2()
    make_fig3()
    print("Generated 3 figures (PNG + PDF) in", OUT_DIR)
