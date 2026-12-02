import Mathlib
open Finset

-- Every hammer in the box, no idea.
theorem gauss_mash (n : ℕ) : 2 * ∑ i ∈ range (n + 1), i = n * (n + 1) := by
  first | rfl | decide | omega | norm_num | ring | linarith | simp | tauto | aesop

-- One idea (induction), then two of the same hammers.
theorem gauss (n : ℕ) : 2 * ∑ i ∈ range (n + 1), i = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [sum_range_succ, mul_add, ih]
    ring
