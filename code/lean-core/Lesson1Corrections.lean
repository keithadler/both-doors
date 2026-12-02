import Std.Tactic.BVDecide
-- Examples behind the corrections applied to Segment 1 on 2 December 2026. No Mathlib; `bv_decide` needs the one Std import above.
-- Meant to report 1 error: the `rfl` on two functions.

-- Lesson 1.2: the first snippet, renamed so that it also compiles under `import Mathlib`
theorem imp_trans' {A B C : Prop} (f : A → B) (g : B → C) : A → C :=
  fun a => g (f a)

-- Lesson 1.8: bv_decide leaves a `_native` axiom
theorem a_bv (x y : BitVec 32) : x &&& y = y &&& x := by bv_decide
#print axioms a_bv

-- Lesson 1.8: decide +kernel before native_decide
theorem dk : ∀ n : Fin 200, n * n % 4 ≠ 2 := by decide +kernel
#print axioms dk
theorem nd : ∀ n : Fin 200, n * n % 4 ≠ 2 := by native_decide
#print axioms nd

-- Lesson 1.3: an equality that is not a computation
example : (fun x : Nat => 0 + x) = (fun x => x) := rfl          -- expected error
example : (fun x : Nat => 0 + x) = (fun x => x) := by funext x; simp
