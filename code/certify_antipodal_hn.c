/*
 * Zero-libm C99 Exact Integer/Rational Sturm Certifier for the
 * Two-Antipodal-Impurity Hatano-Nelson Ring.
 *
 * Uses fixed-width 2048-bit (64 x 32-bit limbs) signed exact integer arithmetic
 * with zero floating-point operations, zero libm calls, and zero dynamic
 * allocation. Builds cleanly under -ffp-contract=off -mno-fma -fno-builtin
 * with byte-identical output across -O0, -O2, and UBSan+ASan.
 *
 * Certifies exact positive root counts of the secular polynomial
 *   S_{M, sigma, C}(x) = (x - 4 + sigma) * P_M(x) - C,
 * where P_M(x) = U_{M-1}(sqrt(x)/2)^2 is generated via exact integer
 * Chebyshev recurrences, for:
 *   1. Opposite real impurities (sigma = -v^2 <= 0): exact count 1 on (0, inf),
 *      zero roots on [0, 4 + v^2] (n_real = 2).
 *   2. Even M (M = 2, 4, 6) PT-symmetric gain/loss (sigma = +gamma^2):
 *      monotonic staircase 2 -> 6 -> ... -> 2M - 2, never reaching 2M.
 *   3. Odd M (M = 3, 5, 7) PT-symmetric gain/loss (sigma = +gamma^2):
 *      - Weak-asymmetry regime C < 4/(M^2 - 1): open all-real window 2M
 *        on (gamma_*^2, 4 + C) followed by reentrant loss 2M -> 2M - 2
 *        across gamma^2 = 4 + C (including M=3, C=1/8 at gamma^2 = 1/2, 65/16, 5).
 *      - Critical regime C = 4/(M^2 - 1): EP4 at x = 0, gamma^2 = 4 + C.
 *      - Strong-asymmetry regime C > 4/(M^2 - 1): monotonic 2 -> ... -> 2M - 2.
 *   4. Paired sabotage controls (--sabotage): verifies that the intact control
 *      passes while sign-flipped / wrong-threshold mutants are rejected.
 */

#include <assert.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define NLIMBS 64
#define MAXDEG 24

typedef struct {
    int sign; /* -1, 0, +1 */
    uint32_t limb[NLIMBS]; /* little-endian base 2^32 */
} BigInt;

typedef struct {
    int deg; /* -1 for zero polynomial */
    BigInt c[MAXDEG + 1];
} Poly;

static int g_overflow = 0;

static BigInt bi_zero(void) {
    BigInt r;
    r.sign = 0;
    memset(r.limb, 0, sizeof(r.limb));
    return r;
}

static BigInt bi_from_i64(int64_t v) {
    BigInt r = bi_zero();
    if (v == 0) return r;
    uint64_t uv;
    if (v < 0) {
        r.sign = -1;
        uv = (uint64_t)(-(v + 1)) + 1ULL;
    } else {
        r.sign = 1;
        uv = (uint64_t)v;
    }
    r.limb[0] = (uint32_t)(uv & 0xFFFFFFFFULL);
    r.limb[1] = (uint32_t)(uv >> 32);
    return r;
}

static int bi_top_limb(const BigInt *a) {
    for (int i = NLIMBS - 1; i >= 0; --i) {
        if (a->limb[i] != 0) return i;
    }
    return -1;
}

static void bi_norm(BigInt *a) {
    if (bi_top_limb(a) < 0) a->sign = 0;
}

static int bi_cmp_abs(const BigInt *a, const BigInt *b) {
    for (int i = NLIMBS - 1; i >= 0; --i) {
        if (a->limb[i] != b->limb[i]) {
            return (a->limb[i] < b->limb[i]) ? -1 : 1;
        }
    }
    return 0;
}

static BigInt bi_neg(BigInt a) {
    a.sign = -a.sign;
    return a;
}

static BigInt bi_add_abs(const BigInt *a, const BigInt *b) {
    BigInt r = bi_zero();
    uint64_t carry = 0;
    for (int i = 0; i < NLIMBS; ++i) {
        uint64_t s = (uint64_t)a->limb[i] + (uint64_t)b->limb[i] + carry;
        r.limb[i] = (uint32_t)(s & 0xFFFFFFFFULL);
        carry = s >> 32;
    }
    if (carry != 0) g_overflow = 1;
    r.sign = 1;
    bi_norm(&r);
    return r;
}

static BigInt bi_sub_abs(const BigInt *a, const BigInt *b) {
    /* Assumes |a| >= |b|. */
    BigInt r = bi_zero();
    int64_t borrow = 0;
    for (int i = 0; i < NLIMBS; ++i) {
        int64_t d = (int64_t)a->limb[i] - (int64_t)b->limb[i] - borrow;
        if (d < 0) {
            d += ((int64_t)1 << 32);
            borrow = 1;
        } else {
            borrow = 0;
        }
        r.limb[i] = (uint32_t)d;
    }
    r.sign = 1;
    bi_norm(&r);
    return r;
}

static BigInt bi_add(const BigInt *a, const BigInt *b) {
    if (a->sign == 0) return *b;
    if (b->sign == 0) return *a;
    if (a->sign == b->sign) {
        BigInt r = bi_add_abs(a, b);
        if (r.sign != 0) r.sign = a->sign;
        return r;
    }
    int c = bi_cmp_abs(a, b);
    if (c == 0) return bi_zero();
    if (c > 0) {
        BigInt r = bi_sub_abs(a, b);
        r.sign = a->sign;
        return r;
    } else {
        BigInt r = bi_sub_abs(b, a);
        r.sign = b->sign;
        return r;
    }
}

static BigInt bi_sub(const BigInt *a, const BigInt *b) {
    BigInt nb = bi_neg(*b);
    return bi_add(a, &nb);
}

static BigInt bi_mul(const BigInt *a, const BigInt *b) {
    if (a->sign == 0 || b->sign == 0) return bi_zero();
    int ta = bi_top_limb(a);
    int tb = bi_top_limb(b);
    if (ta + tb >= NLIMBS) {
        g_overflow = 1;
        return bi_zero();
    }
    BigInt r = bi_zero();
    for (int i = 0; i <= ta; ++i) {
        uint64_t carry = 0;
        for (int j = 0; j <= tb; ++j) {
            if (i + j >= NLIMBS) {
                g_overflow = 1;
                return bi_zero();
            }
            uint64_t prod = (uint64_t)a->limb[i] * (uint64_t)b->limb[j]
                          + (uint64_t)r.limb[i + j] + carry;
            r.limb[i + j] = (uint32_t)(prod & 0xFFFFFFFFULL);
            carry = prod >> 32;
        }
        if (carry != 0) {
            if (i + tb + 1 >= NLIMBS) {
                g_overflow = 1;
                return bi_zero();
            }
            r.limb[i + tb + 1] += (uint32_t)carry;
        }
    }
    r.sign = a->sign * b->sign;
    bi_norm(&r);
    return r;
}

static int bi_bit_len(const BigInt *a) {
    int t = bi_top_limb(a);
    if (t < 0) return 0;
    uint32_t w = a->limb[t];
    int b = 0;
    while (w > 0) { w >>= 1; ++b; }
    return t * 32 + b;
}

static void bi_shl1(BigInt *a) {
    uint32_t carry = 0;
    for (int i = 0; i < NLIMBS; ++i) {
        uint32_t nc = a->limb[i] >> 31;
        a->limb[i] = (a->limb[i] << 1) | carry;
        carry = nc;
    }
    if (carry != 0) g_overflow = 1;
}

static int bi_get_bit(const BigInt *a, int k) {
    return (int)((a->limb[k / 32] >> (k % 32)) & 1U);
}

static void bi_set_bit(BigInt *a, int k) {
    a->limb[k / 32] |= (1U << (k % 32));
}

static void bi_divmod_abs(const BigInt *a, const BigInt *b, BigInt *q, BigInt *rem) {
    BigInt qq = bi_zero();
    BigInt rr = bi_zero();
    int nbits = bi_bit_len(a);
    for (int k = nbits - 1; k >= 0; --k) {
        bi_shl1(&rr);
        if (bi_get_bit(a, k)) rr.limb[0] |= 1U;
        rr.sign = (bi_top_limb(&rr) >= 0) ? 1 : 0;
        if (bi_cmp_abs(&rr, b) >= 0) {
            rr = bi_sub_abs(&rr, b);
            bi_set_bit(&qq, k);
        }
    }
    qq.sign = (bi_top_limb(&qq) >= 0) ? 1 : 0;
    bi_norm(&rr);
    *q = qq;
    *rem = rr;
}

static BigInt bi_div_exact(const BigInt *a, const BigInt *b) {
    if (a->sign == 0) return bi_zero();
    BigInt q, rem;
    bi_divmod_abs(a, b, &q, &rem);
    if (rem.sign != 0) g_overflow = 1; /* exactness check */
    q.sign = a->sign * b->sign;
    bi_norm(&q);
    return q;
}

static BigInt bi_gcd(BigInt a, BigInt b) {
    a.sign = (a.sign != 0) ? 1 : 0;
    b.sign = (b.sign != 0) ? 1 : 0;
    while (b.sign != 0) {
        BigInt q, r;
        bi_divmod_abs(&a, &b, &q, &r);
        a = b;
        b = r;
    }
    return a;
}

/* --- Polynomial operations over Z[x] --- */

static Poly poly_zero(void) {
    Poly p;
    p.deg = -1;
    for (int i = 0; i <= MAXDEG; ++i) p.c[i] = bi_zero();
    return p;
}

static void poly_norm(Poly *p) {
    int d = MAXDEG;
    while (d >= 0 && p->c[d].sign == 0) --d;
    p->deg = d;
}

static void poly_primitive(Poly *p) {
    poly_norm(p);
    if (p->deg < 0) return;
    BigInt g = bi_zero();
    for (int i = 0; i <= p->deg; ++i) {
        if (p->c[i].sign != 0) {
            g = (g.sign == 0) ? p->c[i] : bi_gcd(g, p->c[i]);
            if (g.sign != 0) g.sign = 1;
        }
    }
    if (g.sign > 0 && !(bi_top_limb(&g) == 0 && g.limb[0] == 1)) {
        for (int i = 0; i <= p->deg; ++i) {
            if (p->c[i].sign != 0) p->c[i] = bi_div_exact(&p->c[i], &g);
        }
    }
}

static Poly poly_deriv(const Poly *p) {
    Poly r = poly_zero();
    if (p->deg <= 0) return r;
    for (int i = 1; i <= p->deg; ++i) {
        BigInt k = bi_from_i64(i);
        r.c[i - 1] = bi_mul(&p->c[i], &k);
    }
    poly_norm(&r);
    return r;
}

/* Pseudo-remainder: compute r in Z[x] with c * a = q * b + r, deg(r) < deg(b), c > 0. */
static Poly poly_prem_pos(const Poly *a, const Poly *b) {
    Poly r = *a;
    poly_norm(&r);
    if (b->deg < 0) { g_overflow = 1; return poly_zero(); }
    if (r.deg < b->deg) return r;
    BigInt lc_b = b->c[b->deg];
    BigInt abs_lc_b = lc_b;
    abs_lc_b.sign = 1;
    while (r.deg >= b->deg) {
        int shift = r.deg - b->deg;
        BigInt lc_r = r.c[r.deg];
        /* Scale r by |lc_b|, subtract sgn(lc_b)*lc_r * x^shift * b */
        BigInt factor = lc_r;
        if (lc_b.sign < 0) factor = bi_neg(factor);
        for (int i = 0; i <= r.deg; ++i) {
            r.c[i] = bi_mul(&r.c[i], &abs_lc_b);
        }
        for (int i = 0; i <= b->deg; ++i) {
            BigInt sub = bi_mul(&factor, &b->c[i]);
            r.c[i + shift] = bi_sub(&r.c[i + shift], &sub);
        }
        poly_norm(&r);
        poly_primitive(&r);
    }
    return r;
}

/* Build P_M(x) = U_{M-1}(sqrt(x)/2)^2 as exact polynomial in Z[x]. */
static Poly build_P_M(int M) {
    assert(M >= 1 && 2 * (M - 1) <= MAXDEG);
    /* Recurrence for U_k(t/2) in t: U_0 = 1, U_1 = t, U_k = t U_{k-1} - U_{k-2}. */
    Poly u0 = poly_zero();
    u0.deg = 0;
    u0.c[0] = bi_from_i64(1);
    Poly u1 = poly_zero();
    u1.deg = 1;
    u1.c[1] = bi_from_i64(1);
    Poly u = (M == 1) ? u0 : u1;
    for (int k = 2; k < M; ++k) {
        Poly unext = poly_zero();
        for (int i = 0; i <= u1.deg; ++i) {
            unext.c[i + 1] = u1.c[i];
        }
        for (int i = 0; i <= u0.deg; ++i) {
            unext.c[i] = bi_sub(&unext.c[i], &u0.c[i]);
        }
        poly_norm(&unext);
        u0 = u1;
        u1 = unext;
        u = u1;
    }
    /* Square u(t) and extract even powers -> P_M(x). */
    Poly sq = poly_zero();
    for (int i = 0; i <= u.deg; ++i) {
        for (int j = 0; j <= u.deg; ++j) {
            BigInt pr = bi_mul(&u.c[i], &u.c[j]);
            sq.c[i + j] = bi_add(&sq.c[i + j], &pr);
        }
    }
    poly_norm(&sq);
    Poly pm = poly_zero();
    for (int k = 0; k <= sq.deg; k += 2) {
        pm.c[k / 2] = sq.c[k];
    }
    poly_norm(&pm);
    return pm;
}

/*
 * Build integer-cleared secular polynomial for rational sigma = s_num / s_den
 * and rational C = c_num / c_den:
 *   F(x) = s_den * c_den * (x - 4) * P_M(x) + s_num * c_den * P_M(x) - s_den * c_num * 1.
 */
static Poly build_secular(int M, int64_t s_num, int64_t s_den, int64_t c_num, int64_t c_den) {
    assert(s_den > 0 && c_den > 0);
    Poly pm = build_P_M(M);
    Poly f = poly_zero();
    BigInt b_sd = bi_from_i64(s_den);
    BigInt b_sn = bi_from_i64(s_num);
    BigInt b_cd = bi_from_i64(c_den);
    BigInt b_cn = bi_from_i64(c_num);
    BigInt sd_cd = bi_mul(&b_sd, &b_cd);
    BigInt sn_cd = bi_mul(&b_sn, &b_cd);
    BigInt sd_cn = bi_mul(&b_sd, &b_cn);
    BigInt m4 = bi_from_i64(-4);
    BigInt shift_c = bi_mul(&m4, &sd_cd);
    shift_c = bi_add(&shift_c, &sn_cd); /* s_den*c_den*(-4) + s_num*c_den */

    for (int i = 0; i <= pm.deg; ++i) {
        BigInt t1 = bi_mul(&sd_cd, &pm.c[i]);
        f.c[i + 1] = bi_add(&f.c[i + 1], &t1);
        BigInt t0 = bi_mul(&shift_c, &pm.c[i]);
        f.c[i] = bi_add(&f.c[i], &t0);
    }
    f.c[0] = bi_sub(&f.c[0], &sd_cn);
    poly_norm(&f);
    poly_primitive(&f);
    return f;
}

static int sign_at_pos_inf(const Poly *p) {
    if (p->deg < 0) return 0;
    return p->c[p->deg].sign;
}

static int sign_at_zero_plus(const Poly *p) {
    if (p->deg < 0) return 0;
    for (int i = 0; i <= p->deg; ++i) {
        if (p->c[i].sign != 0) return p->c[i].sign;
    }
    return 0;
}

static int count_sign_changes(const int *s, int n) {
    int changes = 0;
    int prev = 0;
    for (int i = 0; i < n; ++i) {
        if (s[i] == 0) continue;
        if (prev != 0 && s[i] != prev) ++changes;
        prev = s[i];
    }
    return changes;
}

typedef struct {
    int pos_roots;     /* distinct roots in (0, +inf) */
    int zero_mult;     /* multiplicity of x = 0 */
    int gcd_deg;       /* deg(gcd(f, f')), 0 iff square-free */
    int sturm_len;
} CertResult;

/*
 * Exact Sturm root count on (0, +inf) plus multiplicity at x = 0 and gcd check.
 * Works even when f has repeated roots: Sturm sign-variation difference V(0+) - V(+inf)
 * gives the exact number of DISTINCT roots in (0, +inf), and gcd_deg checks square-freeness.
 */
static CertResult sturm_certify_pos(const Poly *f_in) {
    CertResult res = {0, 0, 0, 0};
    Poly f = *f_in;
    poly_primitive(&f);

    int zm = 0;
    while (zm <= f.deg && f.c[zm].sign == 0) ++zm;
    res.zero_mult = zm;

    Poly chain[MAXDEG + 2];
    chain[0] = f;
    chain[1] = poly_deriv(&f);
    poly_primitive(&chain[1]);
    int len = (chain[1].deg >= 0) ? 2 : 1;
    while (len >= 2 && chain[len - 1].deg > 0) {
        Poly r = poly_prem_pos(&chain[len - 2], &chain[len - 1]);
        if (r.deg < 0) break;
        for (int i = 0; i <= r.deg; ++i) r.c[i] = bi_neg(r.c[i]);
        chain[len++] = r;
    }
    res.sturm_len = len;
    res.gcd_deg = chain[len - 1].deg; /* deg of last nonzero remainder = deg(gcd(f, f')) */

    int s_zero[MAXDEG + 2];
    int s_inf[MAXDEG + 2];
    for (int i = 0; i < len; ++i) {
        s_zero[i] = sign_at_zero_plus(&chain[i]);
        s_inf[i] = sign_at_pos_inf(&chain[i]);
    }
    res.pos_roots = count_sign_changes(s_zero, len) - count_sign_changes(s_inf, len);
    return res;
}

/* Check exact Sturm count on (a_num/a_den, +inf) for integer/rational lower bound. */
static int sign_at_rat_plus(const Poly *p, int64_t a_num, int64_t a_den) {
    /* Shift polynomial by x = t + a: evaluate derivatives at a via Horner/Taylor?
     * Even simpler: here we only need x = 4 + v^2 (an integer/rational), so shift
     * p(t + a_num/a_den) * a_den^deg and inspect sign_at_zero_plus! */
    Poly q = poly_zero();
    Poly base = *p;
    BigInt ad = bi_from_i64(a_den);
    BigInt an = bi_from_i64(a_num);
    /* Substitute x = (a_den * t + a_num) / a_den, multiply by a_den^p->deg */
    for (int i = 0; i <= base.deg; ++i) {
        /* Add base.c[i] * (a_den*t + a_num)^i * a_den^(deg - i) */
        Poly term = poly_zero();
        term.deg = 0;
        term.c[0] = base.c[i];
        for (int k = 0; k < i; ++k) {
            Poly next = poly_zero();
            for (int j = 0; j <= term.deg; ++j) {
                BigInt t1 = bi_mul(&term.c[j], &ad);
                BigInt t0 = bi_mul(&term.c[j], &an);
                next.c[j + 1] = bi_add(&next.c[j + 1], &t1);
                next.c[j] = bi_add(&next.c[j], &t0);
            }
            poly_norm(&next);
            term = next;
        }
        for (int k = i; k < base.deg; ++k) {
            for (int j = 0; j <= term.deg; ++j) term.c[j] = bi_mul(&term.c[j], &ad);
        }
        for (int j = 0; j <= term.deg; ++j) q.c[j] = bi_add(&q.c[j], &term.c[j]);
    }
    poly_norm(&q);
    return sign_at_zero_plus(&q);
}

static int sturm_count_above_rat(const Poly *f_in, int64_t a_num, int64_t a_den) {
    Poly f = *f_in;
    poly_primitive(&f);
    Poly chain[MAXDEG + 2];
    chain[0] = f;
    chain[1] = poly_deriv(&f);
    poly_primitive(&chain[1]);
    int len = (chain[1].deg >= 0) ? 2 : 1;
    while (len >= 2 && chain[len - 1].deg > 0) {
        Poly r = poly_prem_pos(&chain[len - 2], &chain[len - 1]);
        if (r.deg < 0) break;
        for (int i = 0; i <= r.deg; ++i) r.c[i] = bi_neg(r.c[i]);
        chain[len++] = r;
    }
    int s_a[MAXDEG + 2];
    int s_inf[MAXDEG + 2];
    for (int i = 0; i < len; ++i) {
        s_a[i] = sign_at_rat_plus(&chain[i], a_num, a_den);
        s_inf[i] = sign_at_pos_inf(&chain[i]);
    }
    return count_sign_changes(s_a, len) - count_sign_changes(s_inf, len);
}

typedef struct {
    int M;
    int64_t s_num, s_den;
    int64_t c_num, c_den;
    int expected_pos_roots;
    int expected_zero_mult;
    int expected_gcd_deg;
    const char *label;
} TestCase;

static int verify_case(const TestCase *tc) {
    Poly f = build_secular(tc->M, tc->s_num, tc->s_den, tc->c_num, tc->c_den);
    CertResult r = sturm_certify_pos(&f);
    int n_real = 2 * r.pos_roots + (r.zero_mult > 0 ? 1 : 0);
    int ok = (r.pos_roots == tc->expected_pos_roots) &&
             (r.zero_mult == tc->expected_zero_mult) &&
             (r.gcd_deg == tc->expected_gcd_deg) &&
             (g_overflow == 0);
    printf("  [%s] %-46s | M=%d sig=%lld/%lld C=%lld/%lld -> pos_x=%d (n_real_distinct=%d), z_mult=%d, gcd_deg=%d\n",
           ok ? "PASS" : "FAIL", tc->label, tc->M,
           (long long)tc->s_num, (long long)tc->s_den,
           (long long)tc->c_num, (long long)tc->c_den,
           r.pos_roots, n_real, r.zero_mult, r.gcd_deg);
    return ok ? 0 : 1;
}

static int run_sabotage_tests(void) {
    printf("\n--- Paired Sabotage / Mutation Controls ---\n");
    /* 1. Unsabotaged positive control: M=3, C=1/8, gamma^2 = 65/16 -> 3 positive x-roots (all-real, 6 eigenvalues). */
    TestCase control_all_real = {3, 65, 16, 1, 8, 3, 0, 0, "control_unsabotaged (M=3, C=1/8, gam2=65/16)"};
    int control_rc = verify_case(&control_all_real);
    assert(control_rc == 0);

    /* 2. Mutant A: wrong sign on C (replace -C by +C, i.e. c_num = -1/8) violates secular law & loses all-real window. */
    TestCase mutant_wrong_sign_C = {3, 65, 16, -1, 8, 3, 0, 0, "mutant_wrong_sign_C (expect rejection)"};
    int m1_rc = verify_case(&mutant_wrong_sign_C);
    assert(m1_rc != 0);

    /* 3. Mutant B: wrong sign on sigma (sigma = -65/16, opposite-real blockade!) cannot produce 3 positive roots. */
    TestCase mutant_wrong_sign_sigma = {3, -65, 16, 1, 8, 3, 0, 0, "mutant_opposite_sigma (expect rejection)"};
    int m2_rc = verify_case(&mutant_wrong_sign_sigma);
    assert(m2_rc != 0);

    /* 4. Mutant C: wrong parity/threshold claim (M=3, C=1 > 1/2 claiming 3 positive roots at gam2=5). */
    TestCase mutant_false_all_real = {3, 5, 1, 1, 1, 3, 0, 0, "mutant_false_all_real_large_C (expect rejection)"};
    int m3_rc = verify_case(&mutant_false_all_real);
    assert(m3_rc != 0);

    /* 5. Mutant D: even-M parity claim (M=4 claiming 4 positive roots = 2M at gam2=10). */
    TestCase mutant_even_all_real = {4, 10, 1, 1, 4, 4, 0, 0, "mutant_even_M4_false_all_real (expect rejection)"};
    int m4_rc = verify_case(&mutant_even_all_real);
    assert(m4_rc != 0);

    int all_ok = (control_rc == 0) && (m1_rc != 0) && (m2_rc != 0) && (m3_rc != 0) && (m4_rc != 0);
    printf("  Sabotage summary: control_rc=%d, mutants_rejected=(%d,%d,%d,%d) -> %s\n",
           control_rc, m1_rc, m2_rc, m3_rc, m4_rc, all_ok ? "ALL CONTROLS VERIFIED" : "ERROR");
    return all_ok ? 0 : 1;
}

int main(int argc, char **argv) {
    int do_sabotage = 0;
    for (int i = 1; i < argc; ++i) {
        if (strcmp(argv[i], "--sabotage") == 0 || strcmp(argv[i], "--selftest") == 0) {
            do_sabotage = 1;
        }
    }

    printf("==========================================================================\n");
    printf("Zero-libm C99 Exact Sturm Certifier: Two-Antipodal-Impurity Hatano-Nelson\n");
    printf("Arithmetic: 2048-bit exact signed BigInt | FMA=0 | No libm | No float\n");
    printf("==========================================================================\n");

    const TestCase cases[] = {
        /* Theorem 2: Opposite real impurities sigma = -v^2 <= 0 -> always 1 pos x-root (2 real) */
        {2, 0, 1, 1, 2, 1, 0, 0, "Thm2 real blockade M=2, v=0, C=1/2"},
        {3, -9, 4, 1, 8, 1, 0, 0, "Thm2 real blockade M=3, v=3/2, C=1/8"},
        {4, -25, 1, 3, 2, 1, 0, 0, "Thm2 real blockade M=4, v=5, C=3/2"},
        {5, -4, 1, 1, 6, 1, 0, 0, "Thm2 real blockade M=5, v=2, C=1/6"},

        /* Theorem 3 (Even M): monotone staircase 2 -> 6 -> ... -> 2M-2, never 2M */
        {2, 1, 2, 1, 2, 1, 0, 0, "Thm3 even M=2, C=1/2, gam2=1/2 -> 2 real"},
        {2, 100, 1, 1, 2, 1, 0, 0, "Thm3 even M=2, C=1/2, gam2=100 -> 2 real"},
        {4, 2, 1, 1, 5, 1, 0, 0, "Thm3 even M=4, C=1/5, gam2=2 -> 2 real"},
        {4, 3, 1, 1, 5, 3, 0, 0, "Thm3 even M=4, C=1/5, gam2=3 -> 6 real"},
        {4, 50, 1, 1, 5, 3, 0, 0, "Thm3 even M=4, C=1/5, gam2=50 -> 6 real"},
        {6, 1, 1, 1, 8, 1, 0, 0, "Thm3 even M=6, C=1/8, gam2=1 -> 2 real"},
        {6, 5, 2, 1, 8, 3, 0, 0, "Thm3 even M=6, C=1/8, gam2=5/2 -> 6 real"},
        {6, 9, 2, 1, 8, 5, 0, 0, "Thm3 even M=6, C=1/8, gam2=9/2 -> 10 real"},

        /* Theorem 3 (Odd M=3, C_crit = 1/2): weak asymmetry C=1/8 < 1/2 open all-real window */
        {3, 1, 2, 1, 8, 1, 0, 0, "Thm3 odd M=3, C=1/8, gam2=1/2 (below window)"},
        {3, 4, 1, 1, 8, 3, 0, 0, "Thm3 odd M=3, C=1/8, gam2=4 (ALL-REAL=6)"},
        {3, 65, 16, 1, 8, 3, 0, 0, "Thm3 odd M=3, C=1/8, gam2=65/16 (ALL-REAL=6)"},
        {3, 33, 8, 1, 8, 2, 1, 0, "Thm3 odd M=3, C=1/8, gam2=33/8=4+C (x=0 EP2)"},
        {3, 5, 1, 1, 8, 2, 0, 0, "Thm3 odd M=3, C=1/8, gam2=5 (reentrant=4)"},

        /* Theorem 3 (Odd M=3, critical C=1/2 and strong C=1 > 1/2): no all-real window */
        {3, 9, 2, 1, 2, 1, 2, 1, "Thm3 odd M=3, C=1/2, gam2=9/2 (EP4 at x=0)"},
        {3, 5, 1, 1, 2, 2, 0, 0, "Thm3 odd M=3, C=1/2, gam2=5 -> 4 real"},
        {3, 9, 2, 1, 1, 1, 0, 0, "Thm3 odd M=3, C=1, gam2=9/2 -> 2 real"},
        {3, 5, 1, 1, 1, 1, 1, 0, "Thm3 odd M=3, C=1, gam2=5=4+C -> x=0 EP2"},
        {3, 6, 1, 1, 1, 2, 0, 0, "Thm3 odd M=3, C=1, gam2=6 -> 4 real"},

        /* Theorem 3 (Odd M=5, C_crit = 1/6): weak C=1/10 < 1/6 vs strong C=1/4 > 1/6 */
        {5, 1, 2, 1, 10, 1, 0, 0, "Thm3 odd M=5, C=1/10, gam2=1/2 -> 2 real"},
        {5, 2, 1, 1, 10, 3, 0, 0, "Thm3 odd M=5, C=1/10, gam2=2 -> 6 real"},
        {5, 41, 10, 1, 10, 4, 1, 0, "Thm3 odd M=5, C=1/10, gam2=41/10=4+C (x=0 EP2)"},
        {5, 409, 100, 1, 10, 5, 0, 0, "Thm3 odd M=5, C=1/10, gam2=4.09 (ALL-REAL=10)"},
        {5, 5, 1, 1, 10, 4, 0, 0, "Thm3 odd M=5, C=1/10, gam2=5 (reentrant=8)"},
        {5, 42, 10, 1, 4, 3, 0, 0, "Thm3 odd M=5, C=1/4, gam2=4.2 -> 6 real"},
        {5, 5, 1, 1, 4, 4, 0, 0, "Thm3 odd M=5, C=1/4, gam2=5 -> 8 real (no 10)"},

        /* Theorem 3 (Odd M=7, C_crit = 1/12): weak C=1/20 < 1/12 all-real=14 vs reentrant=12 */
        {7, 4049, 1000, 1, 20, 7, 0, 0, "Thm3 odd M=7, C=1/20, gam2=4.049 (ALL-REAL=14)"},
        {7, 5, 1, 1, 20, 6, 0, 0, "Thm3 odd M=7, C=1/20, gam2=5 (reentrant=12)"}
    };

    int n_cases = (int)(sizeof(cases) / sizeof(cases[0]));
    int fails = 0;
    for (int i = 0; i < n_cases; ++i) {
        fails += verify_case(&cases[i]);
    }

    /* Extra blockade check: for M=3, v=3/2 (sigma=-9/4), 4+v^2 = 25/4: 1 root above 25/4, 0 on (0, 25/4]. */
    Poly blk = build_secular(3, -9, 4, 1, 8);
    int above = sturm_count_above_rat(&blk, 25, 4);
    int blockade_ok = (above == 1) && (g_overflow == 0);
    printf("  [%s] Blockade check (M=3, v=3/2, C=1/8): roots above 4+v^2=25/4 is %d\n",
           blockade_ok ? "PASS" : "FAIL", above);
    if (!blockade_ok) ++fails;

    if (do_sabotage) {
        fails += run_sabotage_tests();
    }

    printf("\nC99 certifier summary: %d cases, failures=%d, overflow=%d\n",
           n_cases + 1, fails, g_overflow);
    return (fails == 0 && g_overflow == 0) ? 0 : 1;
}
