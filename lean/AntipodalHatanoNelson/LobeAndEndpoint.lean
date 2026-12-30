import AntipodalHatanoNelson.Defs

namespace AntipodalHatanoNelson

noncomputable section

/-- Angular lobe strict ordering: shifting `theta -> theta - pi / M` strictly decreases
    `angularH C M` whenever `pi / M < theta <= pi / 2` and `sin(M * theta) != 0`. -/
theorem angular_lobe_ordering (M : ℕ) (hM : 2 ≤ M) (C θ : ℝ) (hC : 0 < C)
    (hlo : Real.pi / (M : ℝ) < θ) (hhi : θ ≤ Real.pi / 2)
    (hsin : Real.sin ((M : ℝ) * θ) ≠ 0) :
    angularH C M (θ - Real.pi / (M : ℝ)) < angularH C M θ := by
  have hMpos : (0 : ℝ) < (M : ℝ) := by positivity
  have hMne : (M : ℝ) ≠ 0 := ne_of_gt hMpos
  have hθ'_pos : 0 < θ - Real.pi / (M : ℝ) := sub_pos.mpr hlo
  have hθ'_lt : θ - Real.pi / (M : ℝ) < θ := by
    have : 0 < Real.pi / (M : ℝ) := div_pos Real.pi_pos hMpos
    linarith
  have hsin_lt : Real.sin (θ - Real.pi / (M : ℝ)) < Real.sin θ := by
    apply Real.sin_lt_sin_of_lt_of_le_pi_div_two
    · linarith [Real.pi_pos]
    · exact hhi
    · exact hθ'_lt
  have hsin'_pos : 0 < Real.sin (θ - Real.pi / (M : ℝ)) := by
    apply Real.sin_pos_of_pos_of_lt_pi hθ'_pos
    linarith [Real.pi_pos]
  have hsq_lt : (Real.sin (θ - Real.pi / (M : ℝ))) ^ 2 < (Real.sin θ) ^ 2 := by
    nlinarith
  have hMshift : (M : ℝ) * (θ - Real.pi / (M : ℝ)) = (M : ℝ) * θ - Real.pi := by
    field_simp [hMne]
  have hsinM_sq : (Real.sin ((M : ℝ) * (θ - Real.pi / (M : ℝ)))) ^ 2 =
      (Real.sin ((M : ℝ) * θ)) ^ 2 := by
    rw [hMshift, Real.sin_sub_pi]
    ring
  have hfac_pos : 0 < 4 + C / (Real.sin ((M : ℝ) * θ)) ^ 2 := by
    have hden : 0 < (Real.sin ((M : ℝ) * θ)) ^ 2 := sq_pos_of_ne_zero hsin
    have hdiv : 0 < C / (Real.sin ((M : ℝ) * θ)) ^ 2 := div_pos hC hden
    linarith
  unfold angularH
  rw [hsinM_sq]
  exact mul_lt_mul_of_pos_right hsq_lt hfac_pos

private lemma chebEO_differentiable (m : ℕ) :
    Differentiable ℝ (chebE m) ∧ Differentiable ℝ (chebO m) := by
  induction m with
  | zero =>
    have hE0 : chebE 0 = fun _ => (1 : ℝ) := rfl
    have hO0 : chebO 0 = fun _ => (1 : ℝ) := rfl
    rw [hE0, hO0]
    exact ⟨differentiable_const _, differentiable_const _⟩
  | succ m ihm =>
    have hEd : Differentiable ℝ (chebE (m + 1)) := by
      have : chebE (m + 1) = fun x => x * chebO m x - chebE m x := rfl
      rw [this]
      exact (differentiable_id.mul ihm.2).sub ihm.1
    have hOd : Differentiable ℝ (chebO (m + 1)) := by
      have : chebO (m + 1) = fun x => chebE (m + 1) x - chebO m x := rfl
      rw [this]
      exact hEd.sub ihm.2
    exact ⟨hEd, hOd⟩

private lemma chebE_chebO_deriv_zero (k : ℕ) :
    chebE k 0 = (-1 : ℝ) ^ k ∧
    chebO k 0 = (-1 : ℝ) ^ k * ((k : ℝ) + 1) ∧
    HasDerivAt (chebE k) ((-1 : ℝ) ^ k * (-(((k : ℝ) * ((k : ℝ) + 1)) / 2))) 0 := by
  induction k with
  | zero =>
    have hE0 : chebE 0 = fun _ => (1 : ℝ) := rfl
    have hO0 : chebO 0 = fun _ => (1 : ℝ) := rfl
    refine ⟨by simp [chebE, chebEO], by simp [chebO, chebEO], ?_⟩
    rw [hE0]
    simpa using hasDerivAt_const (0 : ℝ) (1 : ℝ)
  | succ k ih =>
    rcases ih with ⟨ihE, ihO, ihEd⟩
    have hE0 : chebE (k + 1) 0 = (-1 : ℝ) ^ (k + 1) := by
      have : chebE (k + 1) 0 = 0 * chebO k 0 - chebE k 0 := rfl
      rw [this, zero_mul, zero_sub, ihE, pow_succ]
      ring
    have hO0 : chebO (k + 1) 0 = (-1 : ℝ) ^ (k + 1) * (((k + 1 : ℕ) : ℝ) + 1) := by
      have : chebO (k + 1) 0 = chebE (k + 1) 0 - chebO k 0 := rfl
      rw [this, hE0, ihO, pow_succ]
      push_cast
      ring
    have hO_diff : DifferentiableAt ℝ (chebO k) 0 := (chebEO_differentiable k).2 0
    have hmul : HasDerivAt (fun x => x * chebO k x) (1 * chebO k 0 + 0 * deriv (chebO k) 0) 0 :=
      (hasDerivAt_id 0).mul hO_diff.hasDerivAt
    have hsub := hmul.sub ihEd
    have hE_eq : chebE (k + 1) = fun x => x * chebO k x - chebE k x := rfl
    have hval : (1 * chebO k 0 + 0 * deriv (chebO k) 0) -
        (-1 : ℝ) ^ k * (-((k : ℝ) * ((k : ℝ) + 1) / 2)) =
        (-1 : ℝ) ^ (k + 1) * (-((((k + 1 : ℕ) : ℝ) * (((k + 1 : ℕ) : ℝ) + 1)) / 2)) := by
      rw [ihO, pow_succ]
      push_cast
      ring
    rw [hE_eq]
    refine ⟨hE0, hO0, ?_⟩
    rw [← hval]
    exact hsub

/-- Exact zero-endpoint formula for odd `M = 2*k + 1`:
    `P_M(0) = 1` and `P_M'(0) = -(M^2 - 1) / 4`. -/
theorem odd_m_zero_values (k : ℕ) :
    chebP (2 * k + 1) 0 = 1 ∧
    HasDerivAt (chebP (2 * k + 1)) (-((((2 * k + 1 : ℕ) : ℝ) ^ 2 - 1) / 4)) 0 := by
  have hMne : 2 * k + 1 ≠ 0 := by omega
  have hMmod : (2 * k + 1) % 2 = 1 := by omega
  have hkdiv : (2 * k + 1 - 1) / 2 = k := by omega
  have hP_eq : chebP (2 * k + 1) = fun x => (chebE k x) ^ 2 := by
    ext x
    unfold chebP
    simp [hMmod]
  rcases chebE_chebO_deriv_zero k with ⟨hE0, _, hEd⟩
  rw [hP_eq]
  have hpow : ((-1 : ℝ) ^ k) ^ 2 = 1 := by
    rw [← pow_mul, mul_comm, pow_mul]
    simp
  refine ⟨?_, ?_⟩
  · change (chebE k 0) ^ 2 = 1
    rw [hE0]
    exact hpow
  · have hsq := hEd.pow 2
    convert hsq using 1
    rw [hE0]
    have hcast : ((2 * k + 1 : ℕ) : ℝ) = 2 * (k : ℝ) + 1 := by push_cast; ring
    rw [hcast]
    simp only [Nat.cast_ofNat, Nat.reduceSub, pow_one]
    have h2 : (-1 : ℝ) ^ k * (-1 : ℝ) ^ k = 1 := by
      have : (-1 : ℝ) ^ k * (-1 : ℝ) ^ k = ((-1 : ℝ) ^ k) ^ 2 := by ring
      rw [this, hpow]
    linear_combination ((k : ℝ) * ((k : ℝ) + 1)) * h2

/-- Odd-`M` derivative of `H(x) = 4 - x + C / P_M(x)` at `x = 0`:
    `H(0) = 4 + C` and `H'(0) = -1 + C * (M^2 - 1) / 4`, so `H'(0) < 0 ↔ C < 4 / (M^2 - 1)`. -/
theorem odd_m_zero_derivative (k : ℕ) (hk : 1 ≤ k) (C : ℝ) :
    4 - 0 + C / chebP (2 * k + 1) 0 = 4 + C ∧
    HasDerivAt (fun x => 4 - x + C / chebP (2 * k + 1) x)
      (-1 + C * ((((2 * k + 1 : ℕ) : ℝ) ^ 2 - 1) / 4)) 0 ∧
    (-1 + C * ((((2 * k + 1 : ℕ) : ℝ) ^ 2 - 1) / 4) < 0 ↔
      C < 4 / (((2 * k + 1 : ℕ) : ℝ) ^ 2 - 1)) := by
  obtain ⟨hP0, hPd⟩ := odd_m_zero_values k
  have hPne : chebP (2 * k + 1) 0 ≠ 0 := by rw [hP0]; norm_num
  have hlin : HasDerivAt (fun x : ℝ => 4 - x) (-1) 0 := by
    simpa using (hasDerivAt_id 0).const_sub (4 : ℝ)
  have hinv := (hPd.inv hPne).const_mul C
  have hsum : HasDerivAt (fun x => 4 - x + C / chebP (2 * k + 1) x)
      (-1 + C * ((((2 * k + 1 : ℕ) : ℝ) ^ 2 - 1) / 4)) 0 := by
    have hdiv_eq : (fun x => 4 - x + C / chebP (2 * k + 1) x) =
        (fun x => 4 - x + C * (chebP (2 * k + 1) x)⁻¹) := by
      ext x; ring
    rw [hdiv_eq]
    convert hlin.add hinv using 1
    rw [hP0]
    ring
  have hM2_pos : 0 < (((2 * k + 1 : ℕ) : ℝ) ^ 2 - 1) := by
    have hk1 : (1 : ℝ) ≤ (k : ℝ) := by exact_mod_cast hk
    have : ((2 * k + 1 : ℕ) : ℝ) = 2 * (k : ℝ) + 1 := by push_cast; ring
    rw [this]
    nlinarith
  refine ⟨by rw [hP0]; ring, hsum, ?_⟩
  constructor
  · intro hlt
    rw [lt_div_iff₀ hM2_pos]
    linarith
  · intro hlt
    rw [lt_div_iff₀ hM2_pos] at hlt
    linarith

/-- Even-`M` zero pole structure: `P_{2k+2}(0) = 0` and `P_{2k+2}'(0) = (2k+2)^2 / 4 > 0`. -/
theorem even_m_zero_values (k : ℕ) :
    chebP (2 * k + 2) 0 = 0 ∧
    HasDerivAt (chebP (2 * k + 2)) ((((2 * k + 2 : ℕ) : ℝ) ^ 2) / 4) 0 := by
  have hMne : 2 * k + 2 ≠ 0 := by omega
  have hMmod : (2 * k + 2) % 2 ≠ 1 := by omega
  have hkdiv : (2 * k + 2 - 2) / 2 = k := by omega
  have hP_eq : chebP (2 * k + 2) = fun x => x * (chebO k x) ^ 2 := by
    ext x
    unfold chebP
    simp
  rcases chebE_chebO_deriv_zero k with ⟨_, hO0, _⟩
  have hO_diff : DifferentiableAt ℝ (fun x => (chebO k x) ^ 2) 0 :=
    ((chebEO_differentiable k).2.pow 2) 0
  rw [hP_eq]
  refine ⟨by simp, ?_⟩
  have hmul := (hasDerivAt_id 0).mul hO_diff.hasDerivAt
  have hpow : ((-1 : ℝ) ^ k) ^ 2 = 1 := by
    rw [← pow_mul, mul_comm, pow_mul]
    simp
  have hmul' : HasDerivAt (fun x => x * (chebO k x) ^ 2)
      (1 * (chebO k 0) ^ 2 + 0 * deriv (fun x => (chebO k x) ^ 2) 0) 0 := hmul
  convert hmul' using 1
  rw [hO0]
  have hcast : ((2 * k + 2 : ℕ) : ℝ) = 2 * ((k : ℝ) + 1) := by push_cast; ring
  rw [hcast]
  calc
    (2 * ((k : ℝ) + 1)) ^ 2 / 4 = ((k : ℝ) + 1) ^ 2 * 1 := by ring
    _ = ((k : ℝ) + 1) ^ 2 * ((-1 : ℝ) ^ k) ^ 2 := by rw [hpow]
    _ = 1 * ((-1 : ℝ) ^ k * ((k : ℝ) + 1)) ^ 2 + 0 * deriv (fun x => (chebO k x) ^ 2) 0 := by ring

end

end AntipodalHatanoNelson
