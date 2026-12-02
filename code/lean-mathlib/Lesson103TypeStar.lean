import Mathlib
-- Lesson 1.3, "Universes in practice": `Type*` is Mathlib notation.
variable {α : Type*} {β : Type*}
def pairUp (a : α) (b : β) : α × β := (a, b)
#check @pairUp
