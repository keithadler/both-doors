namespace Course
theorem trans {A B C : Prop} (f : A → B) (g : B → C) : A → C :=
  fun a => g (f a)
theorem swap {A B : Prop} (p : A ∧ B) : B ∧ A := ⟨p.2, p.1⟩
def a : Vector Nat 3 := #v[1, 2, 3]
example : ∃ n : Nat, n * n = 49 := ⟨7, rfl⟩
inductive Nat' where
  | zero : Nat'
  | succ : Nat' → Nat'
inductive And' (a b : Prop) : Prop where
  | intro : a → b → And' a b
inductive Or' (a b : Prop) : Prop where
  | inl : a → Or' a b
  | inr : b → Or' a b
inductive False' : Prop
inductive Eq' {α : Sort u} (a : α) : α → Prop where
  | refl : Eq' a a
example : 2 + 2 = 4 := rfl
example (p : Prop) : p ∨ ¬p := Classical.em p
example : 2 ^ 10 = 1024 := by decide
example : ∀ n : Fin 20, n * n % 4 ≠ 2 := by decide
example : False → 2 + 2 = 5 := fun h => h.elim
example : 2 * 3 = 6 := rfl
example (n : Nat) : n + 0 = n := rfl
example : [1, 2] ++ [3] = [1, 2, 3] := rfl
#eval (3 : Nat) - 5
#eval (7 : Nat) / 0
#eval (1 : Nat) / 2 * 2
#eval 7 / 2
#eval 2 + 2
#check 2 + 2
#print axioms Nat.add_comm
#print axioms Classical.em
end Course
