import AntipodalHatanoNelson.Defs

namespace AntipodalHatanoNelson

noncomputable section

/-- Explicit formula for `P_3(x) = (x - 1)^2`. -/
theorem chebP_three (x : ℝ) : chebP 3 x = (x - 1) ^ 2 := by
  have hP3 : chebP 3 x = (chebE 1 x) ^ 2 := by
    unfold chebP
    simp only [OfNat.ofNat_ne_zero, ↓reduceIte, Nat.reduceMod, Nat.reduceSub, Nat.reduceDiv]
  have hE1 : chebE 1 x = x - 1 := by
    change x * 1 - 1 = x - 1; ring
  rw [hP3, hE1]

/-- Concrete `M = 3, C = 1/8` open all-real window witness at `gamma^2 = 65/16`:
    exhibits three distinct positive `x`-roots in `(0, 1/2)`, `(1/2, 1)`, and `(1, 2)`
    (corresponding to all `2M = 6` real eigenvalues). -/
theorem witness_m3_all_real_window :
    ∃ x1 x2 x3 : ℝ, 0 < x1 ∧ x1 < 1 / 2 ∧ 1 / 2 < x2 ∧ x2 < 1 ∧ 1 < x3 ∧ x3 < 2 ∧
      (x1 - 4 + 65 / 16) * chebP 3 x1 - 1 / 8 = 0 ∧
      (x2 - 4 + 65 / 16) * chebP 3 x2 - 1 / 8 = 0 ∧
      (x3 - 4 + 65 / 16) * chebP 3 x3 - 1 / 8 = 0 := by
  let f : ℝ → ℝ := fun x => (x - 4 + 65 / 16) * chebP 3 x - 1 / 8
  have hf_cont : Continuous f := by
    have : f = fun x => (x - 4 + 65 / 16) * (x - 1) ^ 2 - 1 / 8 := by
      ext x; simp [f, chebP_three]
    rw [this]
    continuity
  have hf0 : f 0 < 0 := by norm_num [f, chebP_three]
  have hfh : 0 < f (1 / 2) := by norm_num [f, chebP_three]
  have hf1 : f 1 < 0 := by norm_num [f, chebP_three]
  have hf2 : 0 < f 2 := by norm_num [f, chebP_three]
  obtain ⟨x1, hx1_mem, hx1_eq⟩ := intermediate_value_Icc (by norm_num : (0 : ℝ) ≤ 1 / 2)
    hf_cont.continuousOn ⟨le_of_lt hf0, le_of_lt hfh⟩
  obtain ⟨x2, hx2_mem, hx2_eq⟩ := intermediate_value_Icc' (by norm_num : (1 / 2 : ℝ) ≤ 1)
    hf_cont.continuousOn ⟨le_of_lt hf1, le_of_lt hfh⟩
  obtain ⟨x3, hx3_mem, hx3_eq⟩ := intermediate_value_Icc (by norm_num : (1 : ℝ) ≤ 2)
    hf_cont.continuousOn ⟨le_of_lt hf1, le_of_lt hf2⟩
  have hx1_0 : 0 < x1 := lt_of_le_of_ne hx1_mem.1 (by rintro rfl; linarith)
  have hx1_h : x1 < 1 / 2 := lt_of_le_of_ne hx1_mem.2 (by rintro rfl; linarith)
  have hx2_h : 1 / 2 < x2 := lt_of_le_of_ne hx2_mem.1 (by rintro rfl; linarith)
  have hx2_1 : x2 < 1 := lt_of_le_of_ne hx2_mem.2 (by rintro rfl; linarith)
  have hx3_1 : 1 < x3 := lt_of_le_of_ne hx3_mem.1 (by rintro rfl; linarith)
  have hx3_2 : x3 < 2 := lt_of_le_of_ne hx3_mem.2 (by rintro rfl; linarith)
  exact ⟨x1, x2, x3, hx1_0, hx1_h, hx2_h, hx2_1, hx3_1, hx3_2, hx1_eq, hx2_eq, hx3_eq⟩

/-- Concrete `M = 3, C = 1/8` reentrant loss localization witness at `gamma^2 = 5 > 4 + C`:
    every root on `[0, inf)` lies in `(0, 1) ∪ (1, inf)` (branch uniqueness and total count 4 follow analytically and from C99 Sturm certification). -/
theorem witness_m3_reentrant_quartic (x : ℝ) (hx : 0 ≤ x) :
    (x - 4 + 5) * chebP 3 x - 1 / 8 = 0 ↔
      (0 < x ∧ x < 1 ∧ (x + 1) * (x - 1) ^ 2 = 1 / 8) ∨
      (1 < x ∧ (x + 1) * (x - 1) ^ 2 = 1 / 8) := by
  rw [chebP_three]
  constructor
  · intro h
    have heq : (x + 1) * (x - 1) ^ 2 = 1 / 8 := by linarith
    have hx0 : x ≠ 0 := by
      intro h0; subst h0; norm_num at heq
    have hx1 : x ≠ 1 := by
      intro h1; subst h1; norm_num at heq
    rcases lt_or_gt_of_ne hx1 with hlt | hgt
    · left; exact ⟨lt_of_le_of_ne hx hx0.symm, hlt, heq⟩
    · right; exact ⟨hgt, heq⟩
  · intro h
    rcases h with ⟨_, _, heq⟩ | ⟨_, heq⟩ <;> linarith

/-- Concrete `M = 3` critical coupling `C = 1/2 = 4/(3^2 - 1)` at `gamma^2 = 9/2 = 4 + C`:
    the secular polynomial factors as `x^2 * (x - 3/2)` (a quadruple EP4 at `lam = 0`). -/
theorem witness_m3_critical_ep4 (x : ℝ) :
    (x - 4 + 9 / 2) * chebP 3 x - 1 / 2 = x ^ 2 * (x - 3 / 2) := by
  rw [chebP_three]
  ring

end

end AntipodalHatanoNelson
