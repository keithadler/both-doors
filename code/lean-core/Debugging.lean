-- 1. a failing proof: read the goal like a failing assertion
theorem double (n : Nat) : n + n = 2 * n := by
  rfl

-- 2. the fix
theorem double' (n : Nat) : n + n = 2 * n := by
  omega

-- 3. logging: ask simp what it did
set_option trace.Meta.Tactic.simp.rewrite true in
example (xs : List Nat) : (xs ++ []).length = xs.length := by
  simp

-- 4. a false statement: look for a counterexample before proving
#eval (List.range 10).find? (fun n => ¬ (n * n < 10))

-- 5. a regression test that runs at compile time
def total (xs : List Nat) : Nat := xs.foldl (· + ·) 0
#guard total [1, 2, 3] = 6

-- 6. stepping: each line is a state you can inspect
example (p q : Prop) (hp : p) (hq : q) : q ∧ p := by
  constructor
  · exact hq
  · exact hp
