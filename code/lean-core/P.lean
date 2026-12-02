#eval 2 + 2
#check 2 + 2
theorem zero_add_good (n : Nat) : 0 + n = n := Nat.zero_add n
#print axioms zero_add_good
theorem swap {A B : Prop} (p : A ∧ B) : B ∧ A := ⟨p.2, p.1⟩
theorem trans1 {A B C : Prop} (f : A → B) (g : B → C) : A → C :=
  fun a => g (f a)
example (n : Nat) :
    0 + n = n := by
  sorry
