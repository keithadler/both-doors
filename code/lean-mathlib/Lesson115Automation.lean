import Mathlib
-- Lesson 1.15, "Which automation, what it gives up on, what it leaves behind". Needs Mathlib.
-- Meant to report 4 errors: ring on truncated subtraction, omega on squares, linarith and
-- positivity on a product.
theorem a_rfl : 2 + 2 = 4 := rfl
theorem a_decide : Nat.gcd 12 18 = 6 := by decide
theorem a_simp (xs : List ℕ) : (xs ++ []).length = xs.length := by simp
theorem a_ring (a b : ℤ) : (a + b)^2 = a^2 + 2*a*b + b^2 := by ring
theorem a_aesop (p q r : Prop) (h₁ : p → q) (h₂ : q → r) (hp : p) : r := by aesop
theorem a_omega (n : ℕ) (h : 3 ≤ n) : n - 2 + 2 = n := by omega
theorem a_linarith (x y : ℝ) (h1 : x < y) (h2 : 0 < x) : 0 < x + y := by linarith
theorem a_norm_num : (97 : ℕ).Prime := by norm_num
theorem a_positivity (x : ℝ) : 0 < x^2 + 1 := by positivity
theorem a_grind (f : ℕ → ℕ) (a b : ℕ) (h : a = b) (h' : f a = 3) : f b = 3 := by grind
theorem a_native : Nat.gcd 12 18 = 6 := by native_decide
theorem a_bv (x y : BitVec 32) : x &&& y = y &&& x := by bv_decide

#print axioms a_rfl
#print axioms a_decide
#print axioms a_simp
#print axioms a_ring
#print axioms a_aesop
#print axioms a_omega
#print axioms a_linarith
#print axioms a_norm_num
#print axioms a_positivity
#print axioms a_grind
#print axioms a_native
#print axioms a_bv

example (n : ℕ) (h : 3 ≤ n) : n - 2 + 2 = n := by ring                    -- expected error
example (a b : ℕ) : (a + b)^2 = a^2 + 2*a*b + b^2 := by omega             -- expected error
example (x y : ℝ) (h1 : x < y) (h2 : 0 < x) : 0 < x * y := by linarith    -- expected error
example (x y : ℝ) (h1 : x < y) (h2 : 0 < x) : 0 < x * y := by nlinarith
example (x y : ℝ) (h1 : x < y) (h2 : 0 < x) : 0 < x * y := by positivity  -- expected error

example (a b : ℕ) (h : a ∣ b) (hb : 0 < b) : a ≤ b := by exact?
