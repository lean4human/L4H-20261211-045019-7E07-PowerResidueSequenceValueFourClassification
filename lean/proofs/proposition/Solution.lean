-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Arith.Congruence.PowerResidueRecursionFour

open D5.S3.Arith.Congruence

private theorem a374911Seq_eq_seq (n : ℕ) :
    a374911Seq n = PowerResidueRecursionFour.seq n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases hn : n = 0
    · simp only [a374911Seq.eq_def n, PowerResidueRecursionFour.seq.eq_def n, dif_pos hn]
    · have h₂ := ih (2 ^ n % n) (Nat.mod_lt _ (Nat.pos_of_ne_zero hn))
      have h₃ := ih (3 ^ n % n) (Nat.mod_lt _ (Nat.pos_of_ne_zero hn))
      simp only [a374911Seq.eq_def n, PowerResidueRecursionFour.seq.eq_def n, dif_neg hn, h₂, h₃]

theorem wishpool_solution : wishpool_target_prop := by
  intro n
  rw [a374911Seq_eq_seq n]
  exact PowerResidueRecursionFour.a374911_eq_four n
