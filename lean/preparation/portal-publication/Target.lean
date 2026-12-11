import Mathlib

def a374911Seq (n : ℕ) : ℕ :=
  if hn : n = 0 then 1 else a374911Seq (2 ^ n % n) + a374911Seq (3 ^ n % n)
termination_by n
decreasing_by
  all_goals exact Nat.mod_lt _ (Nat.pos_of_ne_zero hn)

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, a374911Seq n = 4 ↔ n = 3 ∨ n = 9
