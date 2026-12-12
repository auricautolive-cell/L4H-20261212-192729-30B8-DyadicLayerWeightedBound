import Mathlib

def wishpool_target_prop : Prop :=
  ∀ (l : ℕ) (b : ℕ → ℝ), 2 ≤ l →
    b l ≤ 1/2 → b 0 ≤ 3/4 → 2 * b 0 + b 1 ≤ 2 →
    (∀ k : ℕ, 1 ≤ k → k < l → b k + b (k + 1) ≤ 1) →
    (∑ k ∈ Finset.range l, b k / (2 : ℝ) ^ k) + b l / (2 : ℝ) ^ (l - 1) ≤ 5/4
