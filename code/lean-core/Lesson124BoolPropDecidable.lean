-- Lesson 1.24 Bool, Prop and Decidable. Core Lean, no imports.
-- Meant to report 2 errors: `report` (no Decidable instance) and `#eval report'`.
#check 2 + 2 = 4
#check 2 + 2 == 4
#eval 2 + 2 == 4
#eval decide (2 + 2 = 4)

#print Decidable
#check @ite

def size (n : Nat) : String := if n < 10 then "small" else "big"
#eval size 3

def Hits (f : Nat → Bool) : Prop := ∃ n, f n = true

def report (f : Nat → Bool) : String := if Hits f then "hits" else "never"  -- expected error

def HitsBelow (k : Nat) (f : Nat → Bool) : Prop := ∃ n, n < k ∧ f n = true

instance (k : Nat) (f : Nat → Bool) : Decidable (HitsBelow k f) := by
  unfold HitsBelow; infer_instance

def report2 (f : Nat → Bool) : String := if HitsBelow 100 f then "hits" else "never"
#eval report2 (fun n => n * n == 49)

open Classical in
noncomputable def report' (f : Nat → Bool) : String := if Hits f then "hits" else "never"

#print axioms report'
#eval report' (fun _ => true)       -- expected error

-- Exercise 1
#check 3 < 5
#check decide (3 < 5)
#check (3 < 5 : Bool)
#check [1, 2].contains 2
#check 2 ∈ [1, 2]
