import Mathlib

def wishpool_target_prop : Prop :=
  let fibonacci : ℕ → ℕ → Polynomial ℂ := fun k m =>
    let history :=
      Nat.rec (motive := fun _ => ℕ → Polynomial ℂ)
        (fun i => if i = 0 then 1 else 0)
        (fun step previous =>
          Function.update previous (step + 1)
            (Finset.sum (Finset.range (min k (step + 1))) (fun j =>
              (Polynomial.X : Polynomial ℂ) ^ (k - 1 - j) * previous (step - j)))
        m
    history m
  let amplitude : ℕ → ℕ → ℝ := fun k m =>
    sSup (insert 0 {r : ℝ | ∃ z : ℂ,
      z ≠ 0 ∧ (fibonacci k m).eval z = 0 ∧ r = ‖z‖ ^ k})
  let satisfiesEquation : ℕ → ℝ → Prop := fun k t =>
    1 < t ∧ t / (t - 1) ^ (k + 1) = (k : ℝ) ^ k / ((k : ℝ) + 1) ^ (k + 1)
  ∀ k : ℕ, 2 ≤ k → Even k →
    ∃ t : ℝ,
      IsGLB {b : ℝ | ∃ N : ℕ, ∀ m : ℕ, N ≤ m → amplitude k m ≤ b} t ∧
      satisfiesEquation k t ∧
      (∀ u : ℝ, satisfiesEquation k u → u = t)
