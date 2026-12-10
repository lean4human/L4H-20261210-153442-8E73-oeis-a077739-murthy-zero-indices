import Mathlib

def wishpool_target_prop : Prop :=
  let witness := fun (n N : ℕ) =>
    0 < N ∧ n ∣ N ∧ (Nat.digits 10 N).sum = n ∧
      (∃ k r : ℕ, r < 10 ^ k ∧ N = n * 10 ^ k + r) ∧
      N % 10 ^ (Nat.digits 10 n).length = n
  let a : ℕ → ℕ := fun n => sInf {N : ℕ | witness n N}
  ∀ n : ℕ, 1 ≤ n → (a n = 0 ↔ n = 11 ∨ n = 17 ∨ n = 19)
