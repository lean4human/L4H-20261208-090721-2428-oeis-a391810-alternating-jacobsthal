import Mathlib.RingTheory.LaurentSeries
import Mathlib.RingTheory.HahnSeries.Summable
import Mathlib.Algebra.Order.Round

open scoped BigOperators

/-- For a positive row index, the coefficient at exponent `-k` of the bilateral Laurent sum. -/
noncomputable def a391810Entry (n k : ℕ) : ℚ :=
  ∑ᶠ j : ℤ,
    let monomial : LaurentSeries ℚ := HahnSeries.single j 1
    (monomial * (1 - monomial) ^ ((n : ℤ) + j)).coeff (-(k : ℤ))

/-- A001045 with offset zero. -/
def a391810Jacobsthal : ℕ → ℤ
  | 0 => 0
  | 1 => 1
  | n + 2 => a391810Jacobsthal (n + 1) + 2 * a391810Jacobsthal n

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (∑ k ∈ Finset.range (((n + 1) / 2) ^ 2 + 1),
      -((-1 : ℚ) ^ k) * a391810Entry n k) =
      2 * (round ((2 : ℚ) ^ n / 3) : ℚ) ∧
    2 * (round ((2 : ℚ) ^ n / 3) : ℚ) =
      2 * (a391810Jacobsthal n : ℚ)
