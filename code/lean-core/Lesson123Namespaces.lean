-- Lesson 1.23 Namespaces, sections, variable, open, export. Core Lean, no imports.
-- Meant to report 2 errors: `total` outside its namespace, and `xs` after `end`.
namespace Shop
structure Item where
  name : String
  cents : Nat
deriving Repr

def Item.double (i : Item) : Item := { i with cents := 2 * i.cents }
def total (xs : List Item) : Nat := (xs.map (·.cents)).foldl (· + ·) 0
end Shop

#eval Shop.total [⟨"tea", 250⟩, ⟨"cake", 400⟩]
#eval total [⟨"tea", 250⟩]                          -- expected error

open Shop in
#eval total [⟨"tea", 250⟩, ⟨"cake", 400⟩]

#eval (Shop.Item.mk "tea" 250).double
#eval Shop.Item.double (Shop.Item.mk "tea" 250)

section
variable {α : Type} (xs ys : List α)

theorem len_twice : (xs ++ xs).length = 2 * xs.length := by
  simp; omega

#check @len_twice
end

#check xs       -- expected error

namespace Units
def one : Nat := 1
end Units

namespace Shop
export Units (one)
end Shop

#check Shop.one
