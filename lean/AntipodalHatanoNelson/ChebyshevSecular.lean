import AntipodalHatanoNelson.Defs

namespace AntipodalHatanoNelson

noncomputable section

private lemma chebT_step (n : ℕ) (y : ℝ) :
    chebT (n + 2) y = 2 * y * chebT (n + 1) y - chebT n y := rfl

private lemma chebU_step (n : ℕ) (y : ℝ) :
    chebU (n + 2) y = 2 * y * chebU (n + 1) y - chebU n y := rfl

private lemma cheb_pair_step (n : ℕ) (y : ℝ) :
    chebT (n + 1) y = y * chebU n y - (if n = 0 then 0 else chebU (n - 1) y) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    match n with
    | 0 => simp [chebT, chebU]
    | 1 =>
      simp [chebT, chebU]
      ring
    | m + 2 =>
      have ih1 := ih (m + 1) (by omega)
      have ih0 := ih m (by omega)
      simp only [Nat.succ_ne_zero, ↓reduceIte, Nat.add_sub_cancel] at ih1 ⊢
      by_cases hm : m = 0
      · subst hm
        simp [chebT, chebU]
        ring
      · simp only [hm, ↓reduceIte] at ih0
        rw [chebT_step (m + 1) y, ih1, ih0, chebU_step m y]
        cases m with
        | zero => contradiction
        | succ k =>
          have hk1 : k + 1 - 1 = k := by omega
          have hk3 : k + 1 + 2 - 1 = k + 2 := by omega
          rw [hk1, hk3, chebU_step k y]
          ring

/-- Pell identity for Chebyshev polynomials: `T_M(y)^2 - (y^2 - 1) U_{M-1}(y)^2 = 1`. -/
theorem cheb_pell (M : ℕ) (hM : 1 ≤ M) (y : ℝ) :
    (chebT M y) ^ 2 - (y ^ 2 - 1) * (chebU (M - 1) y) ^ 2 = 1 := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hM
  simp only [Nat.add_sub_cancel]
  induction k using Nat.strong_induction_on with
  | ind k ih =>
    match k with
    | 0 => simp [chebT, chebU]
    | 1 =>
      have hT2 : chebT 2 y = 2 * y ^ 2 - 1 := by
        change (2 * y * y - 1 : ℝ) = 2 * y ^ 2 - 1; ring
      have hU1 : chebU 1 y = 2 * y := rfl
      rw [hT2, hU1]
      ring
    | m + 2 =>
      have ihm := ih (m + 1) (by omega) (by omega)
      have h1 := cheb_pair_step (m + 1) y
      simp only [Nat.succ_ne_zero, ↓reduceIte, Nat.add_sub_cancel] at h1
      have hT : chebT (m + 3) y = y * chebU (m + 2) y - chebU (m + 1) y := by
        simpa [Nat.succ_ne_zero] using cheb_pair_step (m + 2) y
      have hU2 : chebU (m + 2) y = 2 * y * chebU (m + 1) y - chebU m y := chebU_step m y
      have hrel : chebT (m + 3) y = y * chebT (m + 2) y + (y ^ 2 - 1) * chebU (m + 1) y := by
        rw [hT, hU2, h1]
        ring
      have hrel2 : chebU (m + 2) y = chebT (m + 2) y + y * chebU (m + 1) y := by
        rw [h1, hU2]
        ring
      rw [hrel, hrel2]
      linear_combination ihm

/-- Exact `2 x 2` Schur-complement secular polynomial identity for the `2M`-site Hatano-Nelson ring
    with antipodal zero-sum impurities `v1 + v2 = 0`. -/
theorem schur_secular_identity (M : ℕ) (hM : 1 ≤ M) (lam v1 v2 g : ℝ) (hv : v1 + v2 = 0) :
    (2 * chebT M (lam / 2) - v1 * chebU (M - 1) (lam / 2)) *
        (2 * chebT M (lam / 2) - v2 * chebU (M - 1) (lam / 2)) -
      (1 + Real.exp (2 * (M : ℝ) * g)) * (1 + Real.exp (-2 * (M : ℝ) * g)) =
    (lam ^ 2 - 4 + v1 * v2) * (chebU (M - 1) (lam / 2)) ^ 2 - 4 * (Real.sinh ((M : ℝ) * g)) ^ 2 := by
  have hpell := cheb_pell M hM (lam / 2)
  have hexp : (1 + Real.exp (2 * (M : ℝ) * g)) * (1 + Real.exp (-2 * (M : ℝ) * g)) =
      4 + 4 * (Real.sinh ((M : ℝ) * g)) ^ 2 := by
    rw [Real.sinh_eq]
    have h2p : Real.exp (2 * (M : ℝ) * g) = (Real.exp ((M : ℝ) * g)) ^ 2 := by
      rw [sq, ← Real.exp_add]
      congr 1; ring
    have h2m : Real.exp (-2 * (M : ℝ) * g) = (Real.exp ((M : ℝ) * g))⁻¹ ^ 2 := by
      have hsq : Real.exp (-2 * (M : ℝ) * g) = (Real.exp (-((M : ℝ) * g))) ^ 2 := by
        rw [sq, ← Real.exp_add]
        congr 1; ring
      rw [hsq, Real.exp_neg]
    have hneg : Real.exp (-((M : ℝ) * g)) = (Real.exp ((M : ℝ) * g))⁻¹ := Real.exp_neg _
    have hne : Real.exp ((M : ℝ) * g) ≠ 0 := Real.exp_ne_zero _
    rw [h2p, h2m, hneg]
    field_simp [hne]
    ring
  have hv_prod : (2 * chebT M (lam / 2) - v1 * chebU (M - 1) (lam / 2)) *
      (2 * chebT M (lam / 2) - v2 * chebU (M - 1) (lam / 2)) =
      4 * (chebT M (lam / 2)) ^ 2 + v1 * v2 * (chebU (M - 1) (lam / 2)) ^ 2 := by
    linear_combination -2 * chebT M (lam / 2) * chebU (M - 1) (lam / 2) * hv
  rw [hv_prod, hexp]
  linear_combination 4 * hpell

/-- Trigonometric representation of `chebU`: `U_n(cos theta) * sin theta = sin((n+1)*theta)`. -/
theorem chebU_cos (n : ℕ) (θ : ℝ) :
    chebU n (Real.cos θ) * Real.sin θ = Real.sin (((n : ℝ) + 1) * θ) := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    match n with
    | 0 => simp [chebU]
    | 1 =>
      have hU1 : chebU 1 (Real.cos θ) = 2 * Real.cos θ := rfl
      have h2 : (((1 : ℕ) : ℝ) + 1) * θ = 2 * θ := by ring
      rw [hU1, h2, Real.sin_two_mul]
      ring
    | m + 2 =>
      have ih1 := ih (m + 1) (by omega)
      have ih0 := ih m (by omega)
      rw [chebU_step m (Real.cos θ)]
      have hlin : (2 * Real.cos θ * chebU (m + 1) (Real.cos θ) - chebU m (Real.cos θ)) * Real.sin θ =
          2 * Real.cos θ * (chebU (m + 1) (Real.cos θ) * Real.sin θ) - chebU m (Real.cos θ) * Real.sin θ := by ring
      rw [hlin, ih1, ih0]
      have ha : (((m + 2 : ℕ) : ℝ) + 1) * θ = ((m : ℝ) + 2) * θ + θ := by
        push_cast; ring
      have hb : ((m : ℝ) + 1) * θ = ((m : ℝ) + 2) * θ - θ := by ring
      have hc : (((m + 1 : ℕ) : ℝ) + 1) * θ = ((m : ℝ) + 2) * θ := by
        push_cast; ring
      rw [ha, hb, hc, Real.sin_add, Real.sin_sub]
      ring

/-- Angular spectral curve identity on `[0, 4]`: `H(4 cos^2 theta) = angularH C M theta`. -/
theorem angular_translation_formula (M : ℕ) (hM : 1 ≤ M) (C θ : ℝ)
    (hsin : Real.sin θ ≠ 0) (hMsin : Real.sin ((M : ℝ) * θ) ≠ 0) :
    4 - 4 * (Real.cos θ) ^ 2 + C / (chebU (M - 1) (Real.cos θ)) ^ 2 =
      angularH C M θ := by
  have hU := chebU_cos (M - 1) θ
  have hMcast : (((M - 1 : ℕ) : ℝ) + 1) = (M : ℝ) := by
    exact_mod_cast Nat.sub_add_cancel hM
  rw [hMcast] at hU
  have hU_ne : chebU (M - 1) (Real.cos θ) ≠ 0 := by
    intro h0
    rw [h0, zero_mul] at hU
    exact hMsin hU.symm
  have hU_eq : chebU (M - 1) (Real.cos θ) = Real.sin ((M : ℝ) * θ) / Real.sin θ :=
    eq_div_of_mul_eq hsin hU
  have hcs : 4 - 4 * (Real.cos θ) ^ 2 = 4 * (Real.sin θ) ^ 2 := by
    have := Real.sin_sq_add_cos_sq θ
    linarith
  rw [hcs, hU_eq, angularH]
  field_simp [hsin, hMsin]

/-- Equivalence between `chebE` / `chebO` and `chebU` at `t / 2`. -/
theorem chebE_chebO_eq (k : ℕ) (t : ℝ) :
    chebE k (t ^ 2) = chebU (2 * k) (t / 2) ∧ t * chebO k (t ^ 2) = chebU (2 * k + 1) (t / 2) := by
  induction k with
  | zero =>
    simp [chebE, chebO, chebEO, chebU]
    ring
  | succ k ih =>
    have hE_def : chebE (k + 1) (t ^ 2) = t ^ 2 * chebO k (t ^ 2) - chebE k (t ^ 2) := rfl
    have hE' : chebE (k + 1) (t ^ 2) = chebU (2 * (k + 1)) (t / 2) := by
      rw [hE_def]
      have hU : chebU (2 * k + 2) (t / 2) = 2 * (t / 2) * chebU (2 * k + 1) (t / 2) - chebU (2 * k) (t / 2) :=
        chebU_step (2 * k) (t / 2)
      have h2k : 2 * (k + 1) = 2 * k + 2 := by omega
      rw [h2k, hU, ← ih.1, ← ih.2]
      ring
    refine ⟨hE', ?_⟩
    have hO_def : chebO (k + 1) (t ^ 2) = chebE (k + 1) (t ^ 2) - chebO k (t ^ 2) := rfl
    have hU3 : chebU (2 * (k + 1) + 1) (t / 2) =
        2 * (t / 2) * chebU (2 * (k + 1)) (t / 2) - chebU (2 * k + 1) (t / 2) := by
      have h2k : 2 * (k + 1) + 1 = (2 * k + 1) + 2 := by omega
      rw [h2k]
      exact chebU_step (2 * k + 1) (t / 2)
    rw [hO_def, hU3, ← hE', ← ih.2]
    ring

/-- For every `M >= 1` and `lam : R`, `chebP M (lam^2) = U_{M-1}(lam/2)^2`. -/
theorem chebP_sq_eq (M : ℕ) (hM : 1 ≤ M) (lam : ℝ) :
    chebP M (lam ^ 2) = (chebU (M - 1) (lam / 2)) ^ 2 := by
  have hM0 : M ≠ 0 := by omega
  unfold chebP
  simp only [hM0, ↓reduceIte]
  by_cases hmod : M % 2 = 1
  · simp only [hmod, ↓reduceIte]
    have hk : 2 * ((M - 1) / 2) = M - 1 := by omega
    have h := (chebE_chebO_eq ((M - 1) / 2) lam).1
    rw [hk] at h
    rw [h]
  · simp only [hmod, ↓reduceIte]
    have hk : 2 * ((M - 2) / 2) + 1 = M - 1 := by omega
    have h := (chebE_chebO_eq ((M - 2) / 2) lam).2
    rw [hk] at h
    rw [← h]
    ring

end

end AntipodalHatanoNelson
