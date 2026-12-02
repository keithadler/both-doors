-- Lesson 1.27 Your first tactic proofs. Core Lean, no imports.
-- Meant to report 3 errors: rw in the wrong order, the failing simp, and the mis-aimed rw.
theorem imp_chain (p q r : Prop) (h₁ : p → q) (h₂ : q → r) : p → r := by
  trace_state
  intro hp
  trace_state
  apply h₂
  trace_state
  apply h₁
  trace_state
  exact hp

#print imp_chain

example (a b c : Nat) (h₁ : a = b) (h₂ : b = c) : a + 1 = c + 1 := by
  rw [h₁]
  rw [h₂]

example (a b c : Nat) (h₁ : a = b) (h₂ : b = c) : a + 1 = c + 1 := by
  rw [h₂]      -- expected error
  rw [h₁]

example (xs : List Nat) : (xs ++ []).length + 0 = xs.length := by
  simp

example (xs : List Nat) : (xs ++ []).length + 0 = xs.length := by
  simp?

example (xs ys : List Nat) : (xs ++ ys).length = ys.length + xs.length := by
  simp         -- expected error

example (xs ys : List Nat) : (xs ++ ys).length = ys.length + xs.length := by
  simp [Nat.add_comm]

example (xs ys : List Nat) : (xs ++ ys).length = ys.length + xs.length := by
  rw [List.length_append, Nat.add_comm]

example (a b c : Nat) (h₁ : a < b) (h₂ : b ≤ c) : a < c + 1 :=
  calc a < b := h₁
    _ ≤ c := h₂
    _ < c + 1 := Nat.lt_succ_self c

example (a b c : Nat) : a * (b * c) = a * (c * b) := by
  rw [Nat.mul_comm]      -- expected error

example (a b c : Nat) : a * (b * c) = a * (c * b) := by
  conv => lhs; arg 2; rw [Nat.mul_comm]

example (a b c : Nat) : a * (b * c) = a * (c * b) := by
  rw [Nat.mul_comm b c]

-- Exercise 2: the goal after the rewrite
example (a b : Nat) (h : a = b) : b + 0 = a := by
  rw [← h]
  trace_state
  rfl
