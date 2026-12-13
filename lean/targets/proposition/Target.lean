import Mathlib

def arrayBlock (q : ℕ) : ℕ := (Nat.sqrt (8 * q) + 1) / 2

def isKurkovArray (A : ℕ → ℕ → ℕ) : Prop :=
  (∀ k, A 0 k = 1) ∧ (∀ n, 0 < n → A n 0 = 0) ∧
    ∀ n k, 0 < n → 0 < k →
      A n k = A n (k - arrayBlock k) + (n + arrayBlock k - 1) * A (n - 1) k

def wishpool_target_prop : Prop :=
  (∃ A, isKurkovArray A) ∧ ∀ A, isKurkovArray A → ∀ n k : ℕ,
    A n (Nat.choose k 2) = Nat.stirlingFirst (n + k) k
