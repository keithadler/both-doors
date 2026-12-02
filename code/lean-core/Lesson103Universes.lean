-- Lesson 1.3, "Universes in practice" and "A quotient you can run". Core Lean, no imports.
-- Meant to report 1 error: `example : Type := List Type`.
#check Nat
#check Type
#check Prop
#check 1 = 1
#check Sort 0
#check Sort 1
#check @List

def Bag := List Type
#check Bag

example : Type := List Type        -- expected error

#check ∀ p : Prop, p → p
#check (α : Type) → α → α
#check ULift.{1} Nat

-- Exercise 1
#check Nat → Type
#check Type → Prop
#check List (List Nat)
#check List Prop

def sameParity : Setoid Nat where
  r a b := a % 2 = b % 2
  iseqv := ⟨fun _ => rfl, fun h => h.symm, fun h₁ h₂ => h₁.trans h₂⟩

def Parity := Quotient sameParity

def Parity.isEven : Parity → Bool :=
  Quotient.lift (fun n => n % 2 == 0) (fun a b (h : a % 2 = b % 2) => by simp [h])

#eval Parity.isEven (Quotient.mk sameParity 4)

theorem three_eq_five : Quotient.mk sameParity 3 = Quotient.mk sameParity 5 :=
  Quotient.sound (by decide : 3 % 2 = 5 % 2)

#print axioms three_eq_five
