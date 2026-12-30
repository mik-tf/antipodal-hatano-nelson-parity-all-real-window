import Mathlib

namespace AntipodalHatanoNelson

noncomputable section

/-- Chebyshev polynomial of the first kind `T_n(y)`. -/
def chebT (n : ℕ) (y : ℝ) : ℝ :=
  (@Nat.rec (fun _ => ℝ × ℝ) ((1 : ℝ), y) (fun _ p => (p.2, 2 * y * p.2 - p.1)) n).1

/-- Chebyshev polynomial of the second kind `U_n(y)`. -/
def chebU (n : ℕ) (y : ℝ) : ℝ :=
  (@Nat.rec (fun _ => ℝ × ℝ) ((1 : ℝ), 2 * y) (fun _ p => (p.2, 2 * y * p.2 - p.1)) n).1

/-- Coupled pair `(E_k(x), O_k(x))` satisfying `U_{2k}(t/2) = E_k(t^2)` and `U_{2k+1}(t/2) = t * O_k(t^2)`. -/
def chebEO (k : ℕ) (x : ℝ) : ℝ × ℝ :=
  @Nat.rec (fun _ => ℝ × ℝ) ((1 : ℝ), (1 : ℝ)) (fun _ p => (x * p.2 - p.1, (x * p.2 - p.1) - p.2)) k

/-- Even-branch reduced polynomial `E_k(x)`. -/
def chebE (k : ℕ) (x : ℝ) : ℝ := (chebEO k x).1

/-- Odd-branch reduced polynomial `O_k(x)`. -/
def chebO (k : ℕ) (x : ℝ) : ℝ := (chebEO k x).2

/-- Secular Chebyshev square polynomial `P_M(x) = U_{M-1}(sqrt(x)/2)^2` in `x = lam^2`. -/
def chebP (M : ℕ) (x : ℝ) : ℝ :=
  if M = 0 then 1
  else if M % 2 = 1 then (chebE ((M - 1) / 2) x) ^ 2
  else x * (chebO ((M - 2) / 2) x) ^ 2

/-- Angular spectral curve `H_ang(C, M, theta) = sin^2(theta) * (4 + C / sin^2(M * theta))`. -/
def angularH (C : ℝ) (M : ℕ) (θ : ℝ) : ℝ :=
  (Real.sin θ) ^ 2 * (4 + C / (Real.sin ((M : ℝ) * θ)) ^ 2)

/-- Product polynomial `∏ i, (x - r i)` from a finite family of real roots `r`. -/
def polyProd {n : ℕ} (r : Fin n → ℝ) (x : ℝ) : ℝ :=
  ∏ i : Fin n, (x - r i)

end

end AntipodalHatanoNelson
