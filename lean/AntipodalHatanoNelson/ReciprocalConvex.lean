import AntipodalHatanoNelson.Defs

namespace AntipodalHatanoNelson

noncomputable section

open BigOperators

private lemma hasDerivAt_finset_prod_sub {n : ℕ} (s : Finset (Fin n)) (r : Fin n → ℝ) (x : ℝ)
    (hx : ∀ i ∈ s, x ≠ r i) :
    HasDerivAt (fun t => ∏ i ∈ s, (t - r i))
      ((∏ i ∈ s, (x - r i)) * ∑ i ∈ s, (x - r i)⁻¹) x := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp [hasDerivAt_const]
  | @insert a s ha ih =>
    have hxs : ∀ i ∈ s, x ≠ r i := fun i hi => hx i (Finset.mem_insert_of_mem hi)
    have hxa : x ≠ r a := hx a (Finset.mem_insert_self a s)
    have hda : HasDerivAt (fun t : ℝ => t - r a) 1 x :=
      (hasDerivAt_id x).sub_const (r a)
    have ihs := ih hxs
    have hmul := hda.mul ihs
    have hfn : (fun t => ∏ i ∈ insert a s, (t - r i)) =
        (fun t => (t - r a) * ∏ i ∈ s, (t - r i)) := by
      ext t; exact Finset.prod_insert ha
    rw [hfn]
    convert hmul using 1
    rw [Finset.prod_insert ha, Finset.sum_insert ha]
    have hne : x - r a ≠ 0 := sub_ne_zero.mpr hxa
    field_simp [hne]

/-- First derivative of `polyProd r` via logarithmic sum:
    `(polyProd r)'(x) = polyProd r x * ∑ i, (x - r i)⁻¹` away from roots. -/
theorem hasDerivAt_polyProd {n : ℕ} (r : Fin n → ℝ) (x : ℝ) (hx : ∀ i, x ≠ r i) :
    HasDerivAt (polyProd r) (polyProd r x * ∑ i : Fin n, (x - r i)⁻¹) x := by
  unfold polyProd
  exact hasDerivAt_finset_prod_sub Finset.univ r x (fun i _ => hx i)

/-- First derivative of `1 / polyProd r` away from roots:
    `(1 / P)'(x) = -(1 / P x) * ∑ i, (x - r i)⁻¹`. -/
theorem hasDerivAt_inv_polyProd {n : ℕ} (r : Fin n → ℝ) (x : ℝ) (hx : ∀ i, x ≠ r i) :
    HasDerivAt (fun t => (polyProd r t)⁻¹)
      (-((polyProd r x)⁻¹ * ∑ i : Fin n, (x - r i)⁻¹)) x := by
  have hne : polyProd r x ≠ 0 := by
    unfold polyProd
    rw [Finset.prod_ne_zero_iff]
    intro i _
    exact sub_ne_zero.mpr (hx i)
  have h := (hasDerivAt_polyProd r x hx).inv hne
  convert h using 1
  field_simp [hne]

/-- Exact second derivative formula for `1 / P(x)` where `P(x) = ∏ i, (x - r i)`:
    `(1/P)''(x) = (1 / P(x)) * ((∑ i, (x - r i)⁻¹)^2 + ∑ i, ((x - r i)⁻¹)^2)`. -/
theorem reciprocal_poly_second_deriv {n : ℕ} (r : Fin n → ℝ) (x : ℝ) (hx : ∀ i, x ≠ r i) :
    HasDerivAt (fun t => -((polyProd r t)⁻¹ * ∑ i : Fin n, (t - r i)⁻¹))
      ((polyProd r x)⁻¹ * ((∑ i : Fin n, (x - r i)⁻¹) ^ 2 + ∑ i : Fin n, ((x - r i)⁻¹) ^ 2)) x := by
  have hinvP := hasDerivAt_inv_polyProd r x hx
  have hsum : HasDerivAt (fun t => ∑ i : Fin n, (t - r i)⁻¹)
      (∑ i : Fin n, -(((x - r i) ^ 2)⁻¹)) x := by
    refine HasDerivAt.fun_sum fun i _ => ?_
    have hne : x - r i ≠ 0 := sub_ne_zero.mpr (hx i)
    have hsub : HasDerivAt (fun t : ℝ => t - r i) 1 x := (hasDerivAt_id x).sub_const (r i)
    convert hsub.inv hne using 1
    ring
  have hmul := (hinvP.mul hsum).neg
  have hsq : ∑ i : Fin n, -((x - r i) ^ 2)⁻¹ = -∑ i : Fin n, ((x - r i)⁻¹) ^ 2 := by
    rw [Finset.sum_neg_distrib]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [inv_pow]
  convert hmul using 1
  rw [hsq]
  ring

/-- Positivity of `(1 / P)''(x)` whenever `n >= 1`, `P(x) > 0`, and `x ∉ {r i}`. -/
theorem reciprocal_poly_second_deriv_pos {n : ℕ} (hn : 1 ≤ n) (r : Fin n → ℝ) (x : ℝ)
    (hx : ∀ i, x ≠ r i) (hpos : 0 < polyProd r x) :
    0 < (polyProd r x)⁻¹ * ((∑ i : Fin n, (x - r i)⁻¹) ^ 2 + ∑ i : Fin n, ((x - r i)⁻¹) ^ 2) := by
  let i0 : Fin n := ⟨0, hn⟩
  have hterm : 0 < ((x - r i0)⁻¹) ^ 2 := sq_pos_of_ne_zero (inv_ne_zero (sub_ne_zero.mpr (hx i0)))
  have hsum_nonneg : 0 ≤ ∑ i ∈ Finset.univ.erase i0, ((x - r i)⁻¹) ^ 2 :=
    Finset.sum_nonneg fun i _ => sq_nonneg _
  have hsum_pos : 0 < ∑ i : Fin n, ((x - r i)⁻¹) ^ 2 := by
    have hsp : ∑ i : Fin n, ((x - r i)⁻¹) ^ 2 =
        ((x - r i0)⁻¹) ^ 2 + ∑ i ∈ Finset.univ.erase i0, ((x - r i)⁻¹) ^ 2 :=
      (Finset.add_sum_erase Finset.univ (fun i => ((x - r i)⁻¹) ^ 2) (Finset.mem_univ i0)).symm
    linarith
  have hbr : 0 < (∑ i : Fin n, (x - r i)⁻¹) ^ 2 + ∑ i : Fin n, ((x - r i)⁻¹) ^ 2 :=
    add_pos_of_nonneg_of_pos (sq_nonneg _) hsum_pos
  exact mul_pos (inv_pos.mpr hpos) hbr

/-- Strict convexity of `H(x) = 4 - x + C / P(x)` on any pole-free open interval `(a, b)`
    where `P(x) > 0` and `C > 0`. -/
theorem reciprocal_poly_strict_convex {n : ℕ} (hn : 1 ≤ n) (r : Fin n → ℝ)
    (C a b : ℝ) (hC : 0 < C)
    (hfree : ∀ x ∈ Set.Ioo a b, ∀ i, x ≠ r i)
    (hpos : ∀ x ∈ Set.Ioo a b, 0 < polyProd r x) :
    StrictConvexOn ℝ (Set.Ioo a b) (fun x => 4 - x + C * (polyProd r x)⁻¹) := by
  let f : ℝ → ℝ := fun x => 4 - x + C * (polyProd r x)⁻¹
  let g : ℝ → ℝ := fun x => -((polyProd r x)⁻¹ * ∑ i : Fin n, (x - r i)⁻¹)
  let H' : ℝ → ℝ := fun x => -1 + C * g x
  have hf_deriv : ∀ x ∈ Set.Ioo a b, HasDerivAt f (H' x) x := by
    intro x hx
    have hlin : HasDerivAt (fun t : ℝ => 4 - t) (-1) x := by
      simpa using (hasDerivAt_id x).const_sub (4 : ℝ)
    have hinv := (hasDerivAt_inv_polyProd r x (hfree x hx)).const_mul C
    exact hlin.add hinv
  have hH'_deriv : ∀ x ∈ Set.Ioo a b,
      HasDerivAt H' (C * ((polyProd r x)⁻¹ *
        ((∑ i : Fin n, (x - r i)⁻¹) ^ 2 + ∑ i : Fin n, ((x - r i)⁻¹) ^ 2))) x := by
    intro x hx
    have hd := (reciprocal_poly_second_deriv r x (hfree x hx)).const_mul C
    exact hd.const_add (-1 : ℝ)
  exact strictConvexOn_of_deriv2_pos (convex_Ioo a b)
    (fun x hx => (hf_deriv x hx).continuousAt.continuousWithinAt)
    (fun x hx => by
      have hxI : x ∈ Set.Ioo a b := by
        rwa [isOpen_Ioo.interior_eq] at hx
      have hev : deriv f =ᶠ[nhds x] H' := by
        have hmem : Set.Ioo a b ∈ nhds x := isOpen_Ioo.mem_nhds hxI
        exact Filter.eventually_of_mem hmem fun y hy => (hf_deriv y hy).deriv
      have hderiv2 : deriv^[2] f x = deriv H' x := by
        change deriv (deriv f) x = deriv H' x
        exact hev.deriv_eq
      rw [hderiv2, (hH'_deriv x hxI).deriv]
      exact mul_pos hC (reciprocal_poly_second_deriv_pos hn r x (hfree x hxI) (hpos x hxI)))

end

end AntipodalHatanoNelson
