import Mathlib

open Polynomial

/-- The symmetric Pascal matrix of order n, with zero-based indices. -/
def BacherChapmanTarget.pascal (R : Type*) [Semiring R] (n : ℕ) : Matrix (Fin n) (Fin n) R :=
  Matrix.of fun i j => ((i.val + j.val).choose i.val : R)

/-- The representative of q modulo 3 in the set {-1, 0, 1}. -/
def BacherChapmanTarget.epsilon (q : ℕ) : ℤ :=
  if q % 3 = 0 then 0 else if q % 3 = 1 then 1 else -1

/-- Bacher and Chapman, Conjecture 1.6 in arXiv:math/0212144v2, p. 4. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, ∃ c : Polynomial ℤ,
    c.Monic ∧ c.natDegree = 4 * k ∧ c.reflect (4 * k) = c ∧
    ∀ (p : ℕ) [Fact p.Prime] (e : ℕ), 0 < e → 2 * k ≤ p ^ e →
      let q := p ^ e
      let lift := algebraMap (Polynomial (ZMod p)) (RatFunc (ZMod p))
      lift (BacherChapmanTarget.pascal (ZMod p) (q + k)).charpoly =
        lift (X ^ 2 + X + 1) ^ (((q : ℤ) - BacherChapmanTarget.epsilon q) / 3 - (k : ℤ)) *
        lift (X - 1) ^ (((q : ℤ) + 2 * BacherChapmanTarget.epsilon q) / 3 - (k : ℤ)) *
        lift (c.map (Int.castRingHom (ZMod p)))
