-- Lesson 1.22 Reading a signature: the four kinds of bracket. Core Lean, no imports.
-- Meant to fail in 3 places (6 error messages): the SubA example (3), the autoImplicit-off line (2), and exercise 2 (1).
def pick {α : Type} (xs : List α) (i : Nat) (h : i < xs.length) : α := xs[i]

#check @pick
#eval pick [10, 20, 30] 1 (by decide)
#eval pick (α := Nat) [10, 20, 30] 1 (by decide)
#eval @pick Nat [10, 20, 30] 1 (by decide)

#check @List.map
#check @HAdd.hAdd

def SubA (s t : List Nat) : Prop := ∀ {x : Nat}, x ∈ s → x ∈ t
def SubB (s t : List Nat) : Prop := ∀ ⦃x : Nat⦄, x ∈ s → x ∈ t

example (h : SubA [1] [1, 2]) : True := by
  have h2 := h      -- expected error
  trivial
example (h : SubB [1] [1, 2]) : True := by
  have h2 := h      -- fine
  trivial

def idd (x : β) : β := x
#check @idd

set_option autoImplicit false in
def idd2 (x : γ) : γ := x      -- expected error

-- Exercise 1
#check @Nat.le_of_lt_succ
#check @List.length_append
-- Exercise 2 (expected error)
#eval pick ["a", "b"] 5 (by decide)
