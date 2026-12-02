theorem zero_add_bad (n : Nat) : 0 + n = n := rfl
theorem zero_add_good (n : Nat) : 0 + n = n := Nat.zero_add n
theorem add_zero_ok (n : Nat) : n + 0 = n := rfl
#print axioms zero_add_good
