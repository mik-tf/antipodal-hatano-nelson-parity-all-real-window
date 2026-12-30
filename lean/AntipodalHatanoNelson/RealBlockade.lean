import AntipodalHatanoNelson.Defs

namespace AntipodalHatanoNelson

noncomputable section

/-- On `[0, 4 + v^2]`, when `P(x) >= 0` and `C > 0`, `(x - 4 - v^2) * P(x) - C < 0`. -/
theorem opposite_real_no_root_below (P : ℝ → ℝ) (C v x : ℝ)
    (hC : 0 < C) (hx_hi : x ≤ 4 + v ^ 2) (hP : 0 ≤ P x) :
    (x - 4 - v ^ 2) * P x - C < 0 := by
  have h1 : x - 4 - v ^ 2 ≤ 0 := by linarith
  have h2 : (x - 4 - v ^ 2) * P x ≤ 0 := mul_nonpos_of_nonpos_of_nonneg h1 hP
  linarith

/-- On `[4 + v^2, inf)`, `(x - 4 - v^2) * P(x)` is strictly increasing when `P` is positive
    and nondecreasing on `[4, inf)`. -/
theorem opposite_real_strict_mono (P : ℝ → ℝ) (v : ℝ)
    (hP_pos : ∀ x, 4 ≤ x → 0 < P x)
    (hP_mono : ∀ x y, 4 ≤ x → x ≤ y → P x ≤ P y) :
    StrictMonoOn (fun x => (x - 4 - v ^ 2) * P x) (Set.Ici (4 + v ^ 2)) := by
  intro x hx y hy hxy
  have hx4 : 4 ≤ x := by
    have : 4 + v ^ 2 ≤ x := hx
    have : 0 ≤ v ^ 2 := sq_nonneg v
    linarith
  have hy4 : 4 ≤ y := by linarith
  have hx0 : 0 ≤ x - 4 - v ^ 2 := by
    have : 4 + v ^ 2 ≤ x := hx
    linarith
  have hPy_pos : 0 < P y := hP_pos y hy4
  have hPx_le_Py : P x ≤ P y := hP_mono x y hx4 (le_of_lt hxy)
  have hstep1 : (x - 4 - v ^ 2) * P x ≤ (x - 4 - v ^ 2) * P y :=
    mul_le_mul_of_nonneg_left hPx_le_Py hx0
  have hstep2 : (x - 4 - v ^ 2) * P y < (y - 4 - v ^ 2) * P y := by
    apply mul_lt_mul_of_pos_right _ hPy_pos
    linarith
  linarith

/-- Existence and uniqueness of `x0 > 4 + v^2` solving `(x0 - 4 - v^2) * P(x0) = C`
    when `P` is continuous, positive and nondecreasing on `[4, inf)`. -/
theorem opposite_real_unique_root (P : ℝ → ℝ) (C v : ℝ) (hC : 0 < C)
    (hP_cont : Continuous P)
    (hP_pos : ∀ x, 4 ≤ x → 0 < P x)
    (hP_mono : ∀ x y, 4 ≤ x → x ≤ y → P x ≤ P y) :
    ∃! x0 : ℝ, 4 + v ^ 2 < x0 ∧ (x0 - 4 - v ^ 2) * P x0 = C := by
  let f : ℝ → ℝ := fun x => (x - 4 - v ^ 2) * P x
  have hf_cont : Continuous f :=
    ((continuous_id.sub continuous_const).sub continuous_const).mul hP_cont
  let a : ℝ := 4 + v ^ 2
  have ha4 : 4 ≤ a := by linarith [sq_nonneg v]
  have hPa_pos : 0 < P a := hP_pos a ha4
  let b : ℝ := a + C / P a + 1
  have hab : a < b := by
    have : 0 < C / P a := div_pos hC hPa_pos
    linarith
  have hfa : f a = 0 := by simp [f, a]
  have hfb : C < f b := by
    have hb_ge_a : a ≤ b := le_of_lt hab
    have hPb_ge : P a ≤ P b := hP_mono a b ha4 hb_ge_a
    have hb_diff : b - 4 - v ^ 2 = C / P a + 1 := by simp [b, a]; ring
    have h1 : (C / P a + 1) * P a ≤ (C / P a + 1) * P b := by
      apply mul_le_mul_of_nonneg_left hPb_ge
      have : 0 < C / P a := div_pos hC hPa_pos
      linarith
    have h2 : (C / P a + 1) * P a = C + P a := by
      field_simp [ne_of_gt hPa_pos]
    have hfb_eq : f b = (b - 4 - v ^ 2) * P b := rfl
    rw [hfb_eq, hb_diff]
    linarith
  have hivt : C ∈ Set.Icc (f a) (f b) := by
    rw [hfa]
    exact ⟨le_of_lt hC, le_of_lt hfb⟩
  obtain ⟨x0, hx0_mem, hx0_eq⟩ :=
    intermediate_value_Icc (le_of_lt hab) hf_cont.continuousOn hivt
  have hx0_gt : a < x0 := by
    rcases lt_or_eq_of_le hx0_mem.1 with hlt | heq
    · exact hlt
    · rw [← heq, hfa] at hx0_eq
      linarith
  refine ⟨x0, ⟨hx0_gt, hx0_eq⟩, ?_⟩
  intro y ⟨hy_gt, hy_eq⟩
  have hmono := opposite_real_strict_mono P v hP_pos hP_mono
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have := hmono (le_of_lt hy_gt) (le_of_lt hx0_gt) hlt
    linarith
  · have := hmono (le_of_lt hx0_gt) (le_of_lt hy_gt) hgt
    linarith

/-- Complete real-axis blockade for opposite real impurities `v_1 = +v, v_2 = -v`:
    for every `v : R`, the real eigenvalues are precisely `{+sqrt(x0), -sqrt(x0)}` (exact count 2). -/
theorem opposite_real_blockade (P : ℝ → ℝ) (C v : ℝ) (hC : 0 < C)
    (hP_cont : Continuous P)
    (hP_nonneg : ∀ x, 0 ≤ x → 0 ≤ P x)
    (hP_pos : ∀ x, 4 ≤ x → 0 < P x)
    (hP_mono : ∀ x y, 4 ≤ x → x ≤ y → P x ≤ P y) :
    ∃ x0 : ℝ, 4 + v ^ 2 < x0 ∧
      (∀ lam : ℝ, (lam ^ 2 - 4 - v ^ 2) * P (lam ^ 2) - C = 0 ↔
        lam = Real.sqrt x0 ∨ lam = -Real.sqrt x0) := by
  obtain ⟨x0, ⟨hx0_gt, hx0_eq⟩, hx0_uniq⟩ :=
    opposite_real_unique_root P C v hC hP_cont hP_pos hP_mono
  have hx0_pos : 0 < x0 := by linarith [sq_nonneg v]
  refine ⟨x0, hx0_gt, fun lam => ?_⟩
  constructor
  · intro hzero
    have hgt : 4 + v ^ 2 < lam ^ 2 := by
      by_contra hle
      push Not at hle
      have hneg := opposite_real_no_root_below P C v (lam ^ 2) hC hle (hP_nonneg _ (sq_nonneg lam))
      linarith
    have heq : (lam ^ 2 - 4 - v ^ 2) * P (lam ^ 2) = C := by linarith
    have hl2 : lam ^ 2 = x0 := hx0_uniq (lam ^ 2) ⟨hgt, heq⟩
    have hfact : (lam - Real.sqrt x0) * (lam + Real.sqrt x0) = 0 := by
      have hsq := Real.sq_sqrt (le_of_lt hx0_pos)
      linarith
    rcases mul_eq_zero.mp hfact with h1 | h2
    · left; linarith
    · right; linarith
  · intro hlam
    rcases hlam with rfl | rfl
    · rw [Real.sq_sqrt (le_of_lt hx0_pos)]
      linarith
    · rw [neg_sq, Real.sq_sqrt (le_of_lt hx0_pos)]
      linarith

end

end AntipodalHatanoNelson
