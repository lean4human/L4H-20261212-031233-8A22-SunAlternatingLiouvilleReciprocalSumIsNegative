import Mathlib

def wishpool_target_prop : Prop :=
  ∀ x : ℝ, (1 : ℝ) ≤ x →
    Finset.sum (Finset.Icc (1 : ℕ) ⌊x⌋₊)
      (fun n => (-1 : ℝ) ^ (Int.ofNat n - Int.ofNat (ArithmeticFunction.cardFactors n)) /
        (n : ℝ)) < 0
