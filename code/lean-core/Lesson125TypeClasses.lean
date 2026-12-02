-- Lesson 1.25 Type classes, and how a class differs from a structure. Core Lean, no imports.
-- Meant to report 1 error: `totalArea [(1 : Nat)]` (no instance Shape Nat).
class Shape (α : Type) where
  area : α → Nat

structure Sq where
  side : Nat
structure Rect where
  w : Nat
  h : Nat

instance : Shape Sq where
  area s := s.side * s.side
instance : Shape Rect where
  area r := r.w * r.h

def totalArea {α : Type} [Shape α] (xs : List α) : Nat :=
  (xs.map Shape.area).foldl (· + ·) 0

#eval totalArea [Sq.mk 2, Sq.mk 3]
#eval totalArea [(1 : Nat)]            -- expected error

instance {α β : Type} [Shape α] [Shape β] : Shape (α × β) where
  area p := Shape.area p.1 + Shape.area p.2

#eval Shape.area (Sq.mk 2, Rect.mk 2 5)
#synth Shape (Sq × Rect)

set_option trace.Meta.synthInstance true in
#synth Shape (Sq × Rect)

class Pointed (α : Type) extends Shape α where
  unit : α
  unit_area : area unit = 1

instance : Pointed Sq where
  unit := ⟨1⟩
  unit_area := rfl

structure ShapeS (α : Type) where
  area : α → Nat

def totalAreaS {α : Type} (S : ShapeS α) (xs : List α) : Nat :=
  (xs.map S.area).foldl (· + ·) 0

#eval totalAreaS ⟨fun s : Sq => s.side * s.side⟩ [Sq.mk 2, Sq.mk 3]
