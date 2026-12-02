example : 2 + 2 = 4 := rfl

example (n : Nat) : 0 + n = n :=
  Nat.zero_add n   -- a lemma, proved by induction
