-- lambdas
def addOne : Nat → Nat := fun x => x + 1
#eval addOne 41
#eval (fun x => x * x) 7
#eval (· * 2) 21

-- closures and currying
def scale (k : Nat) : Nat → Nat := fun x => k * x
def triple := scale 3
#eval triple 14

-- LINQ: Where / Select / Aggregate
def xs : List Nat := [1, 2, 3, 4, 5, 6]
#eval xs.filter (· % 2 == 0) |>.map (· * 10)
#eval xs.filter (· % 2 == 0) |>.map (· * 10) |>.foldl (· + ·) 0
#eval xs.any (· > 5)
#eval xs.all (· > 0)

-- SelectMany is bind
#eval [1, 2, 3].flatMap fun x => ([1, 2, 3].filter (x < ·)).map fun y => (x, y)

-- query syntax is do-notation
def safeDiv (a b : Nat) : Option Nat := if b == 0 then none else some (a / b)
def calc3 (a b c : Nat) : Option Nat := do
  let x ← safeDiv a b
  let y ← safeDiv x c
  return x + y
#eval calc3 100 5 2
#eval calc3 100 0 2

-- the laws LINQ users rely on, proved
theorem map_twice {α β γ : Type} (f : α → β) (g : β → γ) (l : List α) :
    (l.map f).map g = l.map (g ∘ f) := by simp

theorem filter_shrinks {α : Type} (p : α → Bool) (l : List α) :
    (l.filter p).length ≤ l.length := List.length_filter_le p l

theorem where_where {α : Type} (p q : α → Bool) (l : List α) :
    (l.filter p).filter q = l.filter (fun x => p x && q x) := by
  simp [List.filter_filter, Bool.and_comm]

-- a proof is a lambda
theorem swap (p q : Prop) : p ∧ q → q ∧ p := fun ⟨hp, hq⟩ => ⟨hq, hp⟩
#print axioms where_where
