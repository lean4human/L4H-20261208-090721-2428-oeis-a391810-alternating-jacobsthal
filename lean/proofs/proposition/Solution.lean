-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.ArithSums.HannaLaurentAlternatingJacobsthal

open D5.S3.ArithSums.HannaLaurentAlternatingJacobsthal (jacobsthal full_formula_five)

private theorem jacobsthal_agrees (n : ℕ) : a391810Jacobsthal n = jacobsthal n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [a391810Jacobsthal, jacobsthal]
  | one => simp [a391810Jacobsthal, jacobsthal]
  | more n h0 h1 => simp [a391810Jacobsthal, jacobsthal, h0, h1]

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  obtain ⟨_, hRound, hRow, _, _⟩ := full_formula_five n hn
  constructor
  · exact hRow
  · rw [jacobsthal_agrees]
    exact_mod_cast hRound
