#!/usr/bin/env python3
"""
Pure-Python numerical & high-precision verification for:
  "Complete Real-Spectrum Classification, Parity Dichotomy, and Open All-Real
   Window in the Two-Antipodal-Impurity Hatano-Nelson Ring"

Uses ONLY numpy, sympy, mpmath (ZERO scipy dependency).
"""

import math
import numpy as np
import mpmath as mp
import sympy as sp

mp.mp.dps = 50


def build_P_M_coeffs(M):
    """Exact integer coefficients [c_0, c_1, ..., c_{M-1}] of P_M(x) = U_{M-1}(sqrt(x)/2)^2."""
    u0 = [1]
    u1 = [0, 1]
    if M == 1:
        u = u0
    elif M == 2:
        u = u1
    else:
        a, b = u0, u1
        for _ in range(2, M):
            c = [0] + b
            for i in range(len(a)):
                c[i] -= a[i]
            a, b = b, c
        u = b
    sq = [0] * (2 * len(u) - 1)
    for i, ci in enumerate(u):
        for j, cj in enumerate(u):
            sq[i + j] += ci * cj
    assert all(sq[k] == 0 for k in range(1, len(sq), 2))
    return [sq[k] for k in range(0, len(sq), 2)]


def eval_poly(coeffs, x):
    acc = coeffs[-1]
    for c in reversed(coeffs[:-1]):
        acc = acc * x + c
    return acc


def poly_roots_mp(coeffs):
    """Find all roots of polynomial c_0 + c_1 x + ... + c_d x^d using mpmath.polyroots."""
    rev = [mp.mpf(c) for c in reversed(coeffs)]
    return mp.polyroots(rev, maxsteps=200, extraprec=30)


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


def count_real_eigs_matrix(H, tol=1e-7):
    ev = np.linalg.eigvals(H)
    re = np.sort(np.real(ev[np.abs(np.imag(ev)) < tol]))
    return len(re), re


def find_lobe_minimum_mp(M, C, theta_lo, theta_hi):
    """Minimize H_ang(theta) on (theta_lo, theta_hi) via monotone bisection on dH/dtheta."""
    C_mp = mp.mpf(C)

    def dH(th):
        s1 = mp.sin(th)
        c1 = mp.cos(th)
        sM = mp.sin(M * th)
        cM = mp.cos(M * th)
        return 2 * s1 * c1 * (4 + C_mp / (sM * sM)) - (s1 * s1) * (2 * M * C_mp * cM / (sM ** 3))

    # For an ODD-M half-lobe ending at pi/2, dH(pi/2) = 0 identically; check sign of H'(0).
    is_half_lobe = (M % 2 == 1) and abs(theta_hi - mp.pi / 2) < mp.mpf("1e-12")
    if is_half_lobe and C_mp >= mp.mpf(4) / (M * M - 1):
        th_star = mp.pi / 2
        val = (mp.sin(th_star) ** 2) * (4 + C_mp / (mp.sin(M * th_star) ** 2))
        return th_star, val

    # On (theta_lo, theta_hi), dH/dtheta goes from -inf (at theta_lo pole) to +inf (at theta_hi pole),
    # or for the weak half-lobe from -inf to >0 just left of pi/2. Bisect safely in 160 steps.
    lo = theta_lo + (theta_hi - theta_lo) * mp.mpf("1e-4")
    hi = theta_hi - (theta_hi - theta_lo) * mp.mpf("1e-4")
    while dH(lo) >= 0:
        lo = theta_lo + (lo - theta_lo) * mp.mpf("0.1")
    while dH(hi) <= 0:
        hi = theta_hi - (theta_hi - hi) * mp.mpf("0.1")
    for _ in range(160):
        mid = (lo + hi) / 2
        if dH(mid) < 0:
            lo = mid
        else:
            hi = mid
    th_star = (lo + hi) / 2
    val = (mp.sin(th_star) ** 2) * (4 + C_mp / (mp.sin(M * th_star) ** 2))
    return th_star, val


def check_theorem1_secular_and_rank():
    print("[1/5] Checking Theorem 1 (exact secular polynomial & 1D eigenspaces)...")
    max_det_err = 0.0
    max_rank_err = 0
    for M in range(2, 11):
        P = build_P_M_coeffs(M)
        assert len(P) == M
        if M % 2 == 1:
            assert P[0] == 1 and P[1] == -(M * M - 1) // 4
        else:
            assert P[0] == 0 and P[1] == (M * M) // 4

        for g, v1 in [(0.15, 1.3 + 0.4j), (0.4, 2.5j), (0.05, 1.7)]:
            v2 = -v1
            C = 4.0 * math.sinh(M * g) ** 2
            H = build_hn_matrix(M, g, v1, v2)
            for lam in [0.7 - 0.3j, 2.1 + 0.2j, -1.4 + 0.8j]:
                det_m = np.linalg.det(lam * np.eye(2 * M) - H)
                x = lam * lam
                det_f = (x - 4.0 + v1 * v2) * eval_poly(P, x) - C
                err = abs(det_m - det_f) / max(1.0, abs(det_m))
                max_det_err = max(max_det_err, err)
            # Check geometric multiplicity 1 at every eigenvalue of H
            evals = np.linalg.eigvals(H)
            for ev in evals:
                rk = np.linalg.matrix_rank(ev * np.eye(2 * M) - H, tol=1e-7)
                if rk != 2 * M - 1:
                    max_rank_err += 1
    assert max_det_err < 1e-12, f"Secular det error too large: {max_det_err}"
    assert max_rank_err == 0, f"Rank != 2M-1 encountered {max_rank_err} times"
    print("  PASS: M=2..10, max relative det error < 1e-12, all eigenspaces 1D.")


def check_theorem2_real_blockade():
    print("[2/5] Checking Theorem 2 (opposite real impurity blockade n_real = 2)...")
    cases = 0
    for M in range(2, 11):
        P = build_P_M_coeffs(M)
        for g in [0.05, 0.2, 0.6]:
            C = 4.0 * math.sinh(M * g) ** 2
            for v in [0.0, 0.5, 2.0, 10.0, 30.0]:
                H = build_hn_matrix(M, g, v, -v)
                n_real, reals = count_real_eigs_matrix(H)
                assert n_real == 2, f"Expected n_real=2 at M={M}, g={g}, v={v}, got {n_real}"
                # In float64, x_0 - (4 + v^2) ~ C / v^{2M-2} can be below machine epsilon for large M, v;
                # check float64 proximity and verify strict inequality > 4 + v^2 in 50-digit mpmath below.
                assert reals[0] ** 2 > (4.0 + v * v) * (1.0 - 1e-10)
                assert reals[1] ** 2 > (4.0 + v * v) * (1.0 - 1e-10)
                # 50-digit polynomial root check
                # (x - 4 - v^2) P_M(x) - C = 0
                v2 = mp.mpf(v) ** 2
                C_mp = 4 * mp.sinh(M * mp.mpf(g)) ** 2
                poly_coeffs = [0] * (len(P) + 1)
                for i, c in enumerate(P):
                    poly_coeffs[i + 1] += mp.mpf(c)
                    poly_coeffs[i] += (-4 - v2) * mp.mpf(c)
                poly_coeffs[0] -= C_mp
                roots = mp.polyroots(list(reversed(poly_coeffs)), maxsteps=200, extraprec=30)
                pos_real_roots = [mp.re(r) for r in roots if abs(mp.im(r)) < mp.mpf("1e-30") and mp.re(r) > 0]
                assert len(pos_real_roots) == 1
                assert pos_real_roots[0] > 4 + v2
                cases += 1
    print(f"  PASS: {cases} configurations across M=2..10, v in [0, 30], all numerically observed n_real=2 and single 50-digit root above 4+v^2.")


def check_theorem3_parity_and_window():
    print("[3/5] Checking Theorem 3 (parity classification, lobe ordering, open all-real window)...")
    # Even M: M = 2, 4, 6, 8, 10 -> monotone staircase 2 -> 6 -> ... -> 2M - 2, never 2M
    for M in [2, 4, 6, 8, 10]:
        C = mp.mpf("0.2")
        g = float(mp.asinh(mp.sqrt(C / 4)) / M)
        L = M // 2
        thresholds = []
        for k in range(1, L):
            th_lo = k * mp.pi / M
            th_hi = (k + 1) * mp.pi / M
            _, val = find_lobe_minimum_mp(M, C, th_lo, th_hi)
            thresholds.append(float(val))
        # Strict ordering of thresholds
        for i in range(len(thresholds) - 1):
            assert thresholds[i] < thresholds[i + 1]
        # Test midpoints between thresholds
        test_pts = [0.5 * thresholds[0]] if thresholds else [1.0]
        for i in range(len(thresholds) - 1):
            test_pts.append(0.5 * (thresholds[i] + thresholds[i + 1]))
        if thresholds:
            test_pts.append(thresholds[-1] + 2.0)
        else:
            test_pts.append(10.0)
        counts = []
        for gam2 in test_pts:
            H = build_hn_matrix(M, g, 1j * math.sqrt(gam2), -1j * math.sqrt(gam2))
            n_real, _ = count_real_eigs_matrix(H)
            counts.append(n_real)
        expected = [2 + 4 * i for i in range(L)] if thresholds else [2, 2]
        assert counts == expected, f"Even M={M}: got {counts}, expected {expected}"
        assert max(counts) == 2 * M - 2
        print(f"  Even M={M:2d}: thresholds={np.round(thresholds, 5)} -> n_real={counts} (max {2*M-2} < {2*M})")

    # Odd M: M = 3, 5, 7, 9 -> both weak (C < 4/(M^2-1)) and strong (C > 4/(M^2-1))
    for M in [3, 5, 7, 9]:
        C_crit = mp.mpf(4) / (M * M - 1)
        L = (M - 1) // 2
        # Weak asymmetry: C = 0.25 * C_crit
        C_weak = C_crit / 4
        g_weak = float(mp.asinh(mp.sqrt(C_weak / 4)) / M)
        full_thresh = []
        for k in range(1, L):
            _, val = find_lobe_minimum_mp(M, C_weak, k * mp.pi / M, (k + 1) * mp.pi / M)
            full_thresh.append(float(val))
        _, half_min = find_lobe_minimum_mp(M, C_weak, L * mp.pi / M, mp.pi / 2)
        h0 = float(4 + C_weak)
        assert float(half_min) < h0
        if full_thresh:
            assert full_thresh[-1] < float(half_min)
        # Test below first, between full lobes, inside open all-real window, above 4+C
        pts = [0.5 * (full_thresh[0] if full_thresh else float(half_min))]
        for i in range(len(full_thresh) - 1):
            pts.append(0.5 * (full_thresh[i] + full_thresh[i + 1]))
        if full_thresh:
            pts.append(0.5 * (full_thresh[-1] + float(half_min)))
        pts.append(0.5 * (float(half_min) + h0))  # inside open all-real window!
        pts.append(h0 + 1.0)  # reentrant loss!
        counts = []
        for gam2 in pts:
            H = build_hn_matrix(M, g_weak, 1j * math.sqrt(gam2), -1j * math.sqrt(gam2))
            n_real, _ = count_real_eigs_matrix(H)
            counts.append(n_real)
        expected = [2 + 4 * i for i in range(L)] + [2 * M, 2 * M - 2]
        assert counts == expected, f"Odd M={M} weak: got {counts}, expected {expected}"
        print(
            f"  Odd  M={M:2d} (C={float(C_weak):.5f} < {float(C_crit):.5f}): "
            f"window=({float(half_min):.6f}, {h0:.6f}), n_real={counts}"
        )

        # Strong asymmetry: C = 2.0 * C_crit
        C_strong = 2 * C_crit
        g_strong = float(mp.asinh(mp.sqrt(C_strong / 4)) / M)
        h0_s = float(4 + C_strong)
        # Check above 4 + C_strong -> must be 2M - 2, never 2M
        H_above = build_hn_matrix(M, g_strong, 1j * math.sqrt(h0_s + 1.0), -1j * math.sqrt(h0_s + 1.0))
        H_below = build_hn_matrix(M, g_strong, 1j * math.sqrt(h0_s - 1e-3), -1j * math.sqrt(h0_s - 1e-3))
        n_above, _ = count_real_eigs_matrix(H_above)
        n_below, _ = count_real_eigs_matrix(H_below)
        assert n_below == 2 * M - 4 and n_above == 2 * M - 2
        print(
            f"  Odd  M={M:2d} (C={float(C_strong):.5f} > {float(C_crit):.5f}): "
            f"4+C={h0_s:.5f}, n_real(below)={n_below} -> n_real(above)={n_above} (never {2*M})"
        )


def check_ep4_and_asymptotics():
    print("[4/5] Checking critical EP4 (C = 4/(M^2-1)) and large-gamma asymptotics...")
    # SymPy exact factorization at M=3,5 critical C = 4/(M^2-1), gamma^2 = 4 + C
    x = sp.Symbol("x")
    for M in [3, 5, 7]:
        P_coeffs = build_P_M_coeffs(M)
        P_sym = sum(sp.Integer(c) * x ** k for k, c in enumerate(P_coeffs))
        C_crit = sp.Rational(4, M * M - 1)
        gam2 = 4 + C_crit
        S_sym = sp.expand((x - 4 + gam2) * P_sym - C_crit)
        # Must be divisible by x^2 (double root at x=0 => quadruple root at lam=0) and not x^3
        assert sp.rem(S_sym, x ** 2, x) == 0
        assert sp.rem(S_sym, x ** 3, x) != 0
    # Exact gauged matrix Jordan nullity at M=3,5 critical coupling (single 4x4 zero block)
    for M in [3, 5]:
        C_crit_sp = sp.Rational(4, M * M - 1)
        lam_seam = sp.Rational(M + 1, M - 1)
        gam_sp = sp.sqrt(4 + C_crit_sp)
        N = 2 * M
        Hm = sp.zeros(N, N)
        for j in range(N - 1):
            Hm[j, j + 1] = 1
            Hm[j + 1, j] = 1
        Hm[0, N - 1] = lam_seam
        Hm[N - 1, 0] = sp.Rational(1, 1) / lam_seam
        Hm[0, 0] = sp.I * gam_sp
        Hm[M, M] = -sp.I * gam_sp
        Hk = sp.eye(N)
        nulls = []
        for _ in range(5):
            Hk = sp.simplify(Hk * Hm)
            nulls.append(N - Hk.rank())
        assert nulls == [1, 2, 3, 4, 4], f"M={M} EP4 nullities got {nulls}"
    # Large-gamma escape of remaining two roots to +- i gamma
    M = 3
    C = 0.125
    g = float(mp.asinh(mp.sqrt(C / 4)) / M)
    gam = 200.0
    H = build_hn_matrix(M, g, 1j * gam, -1j * gam)
    ev = np.linalg.eigvals(H)
    nonreal = sorted([z for z in ev if abs(np.imag(z)) > 1e-6], key=lambda z: np.imag(z))
    assert len(nonreal) == 2
    asymp_err = max(abs(nonreal[0] - (-1j * gam + 2j / gam)), abs(nonreal[1] - (1j * gam - 2j / gam)))
    assert asymp_err < 1e-5
    print("  PASS: M=3,5,7 critical C=4/(M^2-1) has exact x^2 (EP4) factor & nullities [1,2,3,4,4] (M=3,5); large-gamma=200 asymptotic err < 1e-5.")


def check_boundary_stress():
    print("[5/5] Checking boundary stress points (M=3 exact thresholds, near-0 g, large M=10)...")
    # M=3, C=1/8 exact analytical minimum gamma_*^2 = 3 + 3 / (2 * 4^(1/3))
    gam_star_sq = 3.0 + 3.0 / (2.0 * (4.0 ** (1.0 / 3.0)))
    g3 = float(mp.asinh(mp.sqrt(mp.mpf("1") / 32)) / 3)
    for eps in [-1e-4, 1e-4]:
        H = build_hn_matrix(3, g3, 1j * math.sqrt(gam_star_sq + eps), -1j * math.sqrt(gam_star_sq + eps))
        n_real, _ = count_real_eigs_matrix(H, tol=1e-8)
        expected = 2 if eps < 0 else 6
        assert n_real == expected, f"Boundary at gam_star_sq + {eps}: got {n_real}, expected {expected}"
    for eps in [-1e-4, 1e-4]:
        H = build_hn_matrix(3, g3, 1j * math.sqrt(4.125 + eps), -1j * math.sqrt(4.125 + eps))
        n_real, _ = count_real_eigs_matrix(H, tol=1e-8)
        expected = 6 if eps < 0 else 4
        assert n_real == expected, f"Boundary at 4+C + {eps}: got {n_real}, expected {expected}"
    g_tiny = 1e-4
    C_tiny = 4.0 * math.sinh(3.0 * g_tiny) ** 2
    _, th_min = find_lobe_minimum_mp(3, mp.mpf(C_tiny), mp.pi / 3, mp.pi / 2)
    mid_gam = math.sqrt(0.5 * (float(th_min) + 4.0 + C_tiny))
    n_tiny, _ = count_real_eigs_matrix(build_hn_matrix(3, g_tiny, 1j * mid_gam, -1j * mid_gam), tol=1e-7)
    assert n_tiny == 6, f"Near-zero g M=3 mid-window expected 6, got {n_tiny}"
    g10 = float(mp.asinh(mp.sqrt(mp.mpf("0.01") / 4)) / 10)
    n_m10, _ = count_real_eigs_matrix(build_hn_matrix(10, g10, 50.0j, -50.0j), tol=1e-7)
    assert n_m10 == 18, f"Even M=10 expected max 18, got {n_m10}"
    print(f"  PASS: M=3, C=1/8 open window ({gam_star_sq:.8f}, 4.12500000) transitions 2->6->4; near-0 g=1e-4 & M=10 verified.")


if __name__ == "__main__":
    check_theorem1_secular_and_rank()
    check_theorem2_real_blockade()
    check_theorem3_parity_and_window()
    check_ep4_and_asymptotics()
    check_boundary_stress()
    print("\nALL 5 VERIFICATION SUITES PASSED (0 failures, 0 scipy dependencies).")
