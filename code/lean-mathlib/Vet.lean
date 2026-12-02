import Mathlib

-- junk values
#eval (3 - 5 : Nat)
#eval (7 / 2 : Nat)
#eval (7 / 0 : Nat)
#eval (-7 / 2 : Int)
#eval (-7 % 2 : Int)
example : Real.sqrt (-1) = 0 := Real.sqrt_eq_zero_of_nonpos (by norm_num)
example : Real.log 0 = 0 := Real.log_zero
example : (1 : ℝ) / 0 = 0 := div_zero 1

-- where the cast happens
example : ((3 - 5 : ℕ) : ℤ) = 0 := by norm_num
example : ((3 : ℕ) : ℤ) - ((5 : ℕ) : ℤ) = -2 := by norm_num

-- wrong: false at n = 0
example : ¬ ∀ n : ℕ, (n - 1) + 1 = n := by
  intro h; have := h 0; simp at this
-- right
example (n : ℕ) (h : 1 ≤ n) : (n - 1) + 1 = n := by omega

-- vacuous: compiles, says nothing
theorem looks_impressive (n : ℕ) (h1 : n > 5) (h2 : n < 3) : n = 100 := by omega

-- x / x = 1 needs x ≠ 0
example : ¬ ∀ x : ℝ, x / x = 1 := by
  intro h; have := h 0; simp at this
example (x : ℝ) (hx : x ≠ 0) : x / x = 1 := div_self hx

-- ranges
#eval (Finset.range 4).sum (fun i => i)      -- 0+1+2+3
#eval (Finset.Icc 1 4).sum (fun i => i)      -- 1+2+3+4

-- quantifier order
example : ∀ n : ℕ, ∃ m : ℕ, n < m := fun n => ⟨n + 1, by omega⟩
example : ¬ ∃ m : ℕ, ∀ n : ℕ, n < m := by
  rintro ⟨m, h⟩; exact absurd (h m) (lt_irrefl m)

-- worked formalization
theorem odd_sum (n : ℕ) : ∑ i ∈ Finset.range n, (2 * i + 1) = n ^ 2 := by
  induction n with
  | zero => simp
  | succ k ih => rw [Finset.sum_range_succ, ih]; ring

#print axioms odd_sum
#print axioms looks_impressive

-- rfl
example (n : ℕ) : n + 0 = n := rfl
example (n : ℕ) : 0 + n = n := by simp
example : ∀ n, ∃ p, n < p ∧ p.Prime := fun n =>
  let ⟨p, hp, hprime⟩ := Nat.exists_infinite_primes (n + 1); ⟨p, by omega, hprime⟩
example : Irrational (Real.sqrt 2) := irrational_sqrt_two
