-- Lesson 1.28 Unfolding: abbrev, def, irreducible. Core Lean, no imports.
-- Meant to report 6 errors: Add Meters, simp on secret, rfl and decide on the sealed secret,
-- rfl and decide on log2.
def Meters := Nat
#synth Add Meters      -- expected error

abbrev Metres := Nat
#synth Add Metres

def secret : Nat := 42

example : secret = 42 := rfl
example : secret + 0 = 42 := by simp           -- expected error
example : secret + 0 = 42 := by simp [secret]

attribute [irreducible] secret

example : secret = 42 := rfl                   -- expected error
example : secret = 42 := by decide             -- expected error
example : secret = 42 := by unfold secret; rfl
example : secret = 42 := by with_unfolding_all rfl

def log2 (n : Nat) : Nat := if h : n < 2 then 0 else 1 + log2 (n / 2)

#eval log2 8
example : log2 8 = 3 := rfl                    -- expected error
example : log2 8 = 3 := by decide              -- expected error
example : log2 8 = 3 := by simp [log2]
example : log2 8 = 3 := by decide +kernel

def log2' : Nat → Nat → Nat
  | 0, _ => 0
  | fuel + 1, n => if n < 2 then 0 else 1 + log2' fuel (n / 2)

example : log2' 8 8 = 3 := rfl

-- Exercise 2
example : log2 1024 = 10 := by decide +kernel
