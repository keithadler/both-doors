import Mathlib
-- Lesson 1.18, "Limits and error messages". Needs Mathlib.
-- Meant to report 3 errors: the 100-heartbeat timeout, `decide` on a large prime, and the Vector statement.
#count_heartbeats in
theorem p1 : Nat.Prime 1000003 := by norm_num

set_option maxHeartbeats 100 in
theorem p3 (a b c d : ℝ) (h : a < b) (h' : c < d) : a + c < b + d := by linarith   -- expected error

#count_heartbeats in
theorem s16 : ∀ n : Fin 16, n * n % 4 ≠ 2 := by decide

#count_heartbeats in
theorem s200k : ∀ n : Fin 200, n * n % 4 ≠ 2 := by decide +kernel

set_option maxRecDepth 100000 in
#count_heartbeats in
theorem s200 : ∀ n : Fin 200, n * n % 4 ≠ 2 := by decide

#count_heartbeats in
theorem sAll (n : ℕ) : n * n % 4 ≠ 2 := by
  have h := Nat.mod_lt n (show 0 < 4 by norm_num)
  rw [Nat.mul_mod]
  interval_cases n % 4 <;> simp

theorem p2 : Nat.Prime 1000003 := by decide     -- expected error

example (n m : ℕ) (v : Vector ℕ (n + m)) (w : Vector ℕ (m + n)) : v = w := sorry   -- expected error
