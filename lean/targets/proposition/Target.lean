import Mathlib

def wishpool_target_prop : Prop :=
  let u : ℕ → ℝ := fun n => (Nat.nth Nat.Prime n : ℝ) / ((n : ℝ) + 1)
  Set.Infinite {n : ℕ | u n > u (n + 1) ∧ u (n + 1) > u (n + 2)}
