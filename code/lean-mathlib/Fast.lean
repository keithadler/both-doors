import Mathlib

-- Pair 1: the same fact, a short proof by brute force and a longer proof by argument
#count_heartbeats in
theorem sq_short : ∀ n : Fin 150, n.val * n.val < 22500 := by decide

#count_heartbeats in
theorem sq_long : ∀ n : Fin 150, n.val * n.val < 22500 := by
  intro n
  have h : n.val < 150 := n.isLt
  have h2 : n.val ≤ 149 := by omega
  calc n.val * n.val ≤ 149 * 149 := Nat.mul_le_mul h2 h2
    _ < 22500 := by norm_num

-- Pair 2: one word of automation against naming the lemma
#count_heartbeats in
theorem len_short (xs ys : List ℕ) : (xs ++ ys).length = ys.length + xs.length := by
  simp +arith

#count_heartbeats in
theorem len_long (xs ys : List ℕ) : (xs ++ ys).length = ys.length + xs.length := by
  rw [List.length_append, Nat.add_comm]

-- Pair 3: a search tactic against the term it finds
#count_heartbeats in
theorem comm_short (a b c : ℕ) : a * (b + c) = c * a + b * a := by
  ring

#count_heartbeats in
theorem comm_long (a b c : ℕ) : a * (b + c) = c * a + b * a := by
  rw [Nat.mul_add, Nat.mul_comm a b, Nat.mul_comm a c, Nat.add_comm]

-- Pair 4: aesop against two explicit steps
#count_heartbeats in
theorem and_short (p q r : Prop) (hp : p) (hq : q) (hr : r) : (p ∧ q) ∧ (r ∧ p) := by
  aesop

#count_heartbeats in
theorem and_long (p q r : Prop) (hp : p) (hq : q) (hr : r) : (p ∧ q) ∧ (r ∧ p) :=
  ⟨⟨hp, hq⟩, ⟨hr, hp⟩⟩
