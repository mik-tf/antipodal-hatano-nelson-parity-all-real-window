import Mathlib

/-!
# Challenge Statements: Antipodal Two-Impurity Hatano-Nelson Ring

Human-auditable statement-only boundary for `lean-challenge-check` (`<= 250` lines).
Contains the minimal self-contained definitions and `sorry`-stubbed theorem statements
matching `AntipodalHatanoNelson`.
-/

namespace AntipodalHatanoNelson

noncomputable section

open BigOperators

def chebT (n : ℕ) (y : ℝ) : ℝ :=
  (@Nat.rec (fun _ => ℝ × ℝ) ((1 : ℝ), y) (fun _ p => (p.2, 2 * y * p.2 - p.1)) n).1

def chebU (n : ℕ) (y : ℝ) : ℝ :=
  (@Nat.rec (fun _ => ℝ × ℝ) ((1 : ℝ), 2 * y) (fun _ p => (p.2, 2 * y * p.2 - p.1)) n).1

def chebEO (k : ℕ) (x : ℝ) : ℝ × ℝ :=
  @Nat.rec (fun _ => ℝ × ℝ) ((1 : ℝ), (1 : ℝ)) (fun _ p => (x * p.2 - p.1, (x * p.2 - p.1) - p.2)) k

def chebE (k : ℕ) (x : ℝ) : ℝ := (chebEO k x).1

def chebO (k : ℕ) (x : ℝ) : ℝ := (chebEO k x).2

def chebP (M : ℕ) (x : ℝ) : ℝ :=
  if M = 0 then 1
  else if M % 2 = 1 then (chebE ((M - 1) / 2) x) ^ 2
  else x * (chebO ((M - 2) / 2) x) ^ 2

def angularH (C : ℝ) (M : ℕ) (θ : ℝ) : ℝ :=
  (Real.sin θ) ^ 2 * (4 + C / (Real.sin ((M : ℝ) * θ)) ^ 2)

def polyProd {n : ℕ} (r : Fin n → ℝ) (x : ℝ) : ℝ :=
  ∏ i : Fin n, (x - r i)

theorem cheb_pell (M : ℕ) (hM : 1 ≤ M) (y : ℝ) :
    (chebT M y) ^ 2 - (y ^ 2 - 1) * (chebU (M - 1) y) ^ 2 = 1 := by sorry

theorem schur_secular_identity (M : ℕ) (hM : 1 ≤ M) (lam v1 v2 g : ℝ) (hv : v1 + v2 = 0) :
    (2 * chebT M (lam / 2) - v1 * chebU (M - 1) (lam / 2)) *
        (2 * chebT M (lam / 2) - v2 * chebU (M - 1) (lam / 2)) -
      (1 + Real.exp (2 * (M : ℝ) * g)) * (1 + Real.exp (-2 * (M : ℝ) * g)) =
    (lam ^ 2 - 4 + v1 * v2) * (chebU (M - 1) (lam / 2)) ^ 2 - 4 * (Real.sinh ((M : ℝ) * g)) ^ 2 := by sorry

theorem chebU_cos (n : ℕ) (θ : ℝ) :
    chebU n (Real.cos θ) * Real.sin θ = Real.sin (((n : ℝ) + 1) * θ) := by sorry

theorem angular_translation_formula (M : ℕ) (hM : 1 ≤ M) (C θ : ℝ)
    (hsin : Real.sin θ ≠ 0) (hMsin : Real.sin ((M : ℝ) * θ) ≠ 0) :
    4 - 4 * (Real.cos θ) ^ 2 + C / (chebU (M - 1) (Real.cos θ)) ^ 2 =
      angularH C M θ := by sorry

theorem chebP_sq_eq (M : ℕ) (hM : 1 ≤ M) (lam : ℝ) :
    chebP M (lam ^ 2) = (chebU (M - 1) (lam / 2)) ^ 2 := by sorry

theorem reciprocal_poly_second_deriv_pos {n : ℕ} (hn : 1 ≤ n) (r : Fin n → ℝ) (x : ℝ)
    (hx : ∀ i, x ≠ r i) (hpos : 0 < polyProd r x) :
    0 < (polyProd r x)⁻¹ * ((∑ i : Fin n, (x - r i)⁻¹) ^ 2 + ∑ i : Fin n, ((x - r i)⁻¹) ^ 2) := by sorry

theorem reciprocal_poly_strict_convex {n : ℕ} (hn : 1 ≤ n) (r : Fin n → ℝ)
    (C a b : ℝ) (hC : 0 < C)
    (hfree : ∀ x ∈ Set.Ioo a b, ∀ i, x ≠ r i)
    (hpos : ∀ x ∈ Set.Ioo a b, 0 < polyProd r x) :
    StrictConvexOn ℝ (Set.Ioo a b) (fun x => 4 - x + C * (polyProd r x)⁻¹) := by sorry

theorem opposite_real_blockade (P : ℝ → ℝ) (C v : ℝ) (hC : 0 < C)
    (hP_cont : Continuous P)
    (hP_nonneg : ∀ x, 0 ≤ x → 0 ≤ P x)
    (hP_pos : ∀ x, 4 ≤ x → 0 < P x)
    (hP_mono : ∀ x y, 4 ≤ x → x ≤ y → P x ≤ P y) :
    ∃ x0 : ℝ, 4 + v ^ 2 < x0 ∧
      (∀ lam : ℝ, (lam ^ 2 - 4 - v ^ 2) * P (lam ^ 2) - C = 0 ↔
        lam = Real.sqrt x0 ∨ lam = -Real.sqrt x0) := by sorry

theorem angular_lobe_ordering (M : ℕ) (hM : 2 ≤ M) (C θ : ℝ) (hC : 0 < C)
    (hlo : Real.pi / (M : ℝ) < θ) (hhi : θ ≤ Real.pi / 2)
    (hsin : Real.sin ((M : ℝ) * θ) ≠ 0) :
    angularH C M (θ - Real.pi / (M : ℝ)) < angularH C M θ := by sorry

theorem odd_m_zero_values (k : ℕ) :
    chebP (2 * k + 1) 0 = 1 ∧
    HasDerivAt (chebP (2 * k + 1)) (-((((2 * k + 1 : ℕ) : ℝ) ^ 2 - 1) / 4)) 0 := by sorry

theorem odd_m_zero_derivative (k : ℕ) (hk : 1 ≤ k) (C : ℝ) :
    4 - 0 + C / chebP (2 * k + 1) 0 = 4 + C ∧
    HasDerivAt (fun x => 4 - x + C / chebP (2 * k + 1) x)
      (-1 + C * ((((2 * k + 1 : ℕ) : ℝ) ^ 2 - 1) / 4)) 0 ∧
    (-1 + C * ((((2 * k + 1 : ℕ) : ℝ) ^ 2 - 1) / 4) < 0 ↔
      C < 4 / (((2 * k + 1 : ℕ) : ℝ) ^ 2 - 1)) := by sorry

theorem even_m_zero_values (k : ℕ) :
    chebP (2 * k + 2) 0 = 0 ∧
    HasDerivAt (chebP (2 * k + 2)) ((((2 * k + 2 : ℕ) : ℝ) ^ 2) / 4) 0 := by sorry

theorem witness_m3_all_real_window :
    ∃ x1 x2 x3 : ℝ, 0 < x1 ∧ x1 < 1 / 2 ∧ 1 / 2 < x2 ∧ x2 < 1 ∧ 1 < x3 ∧ x3 < 2 ∧
      (x1 - 4 + 65 / 16) * chebP 3 x1 - 1 / 8 = 0 ∧
      (x2 - 4 + 65 / 16) * chebP 3 x2 - 1 / 8 = 0 ∧
      (x3 - 4 + 65 / 16) * chebP 3 x3 - 1 / 8 = 0 := by sorry

theorem witness_m3_critical_ep4 (x : ℝ) :
    (x - 4 + 9 / 2) * chebP 3 x - 1 / 2 = x ^ 2 * (x - 3 / 2) := by sorry

end

end AntipodalHatanoNelson
