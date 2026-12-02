structure Point where
  x : Nat
  y : Nat
deriving Repr, DecidableEq

def p : Point := { x := 1, y := 2 }
def q : Point := { p with x := 10 }

#eval p
#eval q

example : ({ x := 1, y := 2 } : Point) = { x := 1, y := 2 } := rfl
#eval decide (({ x := 1, y := 2 } : Point) = { x := 1, y := 2 })

def setFirst (a : Array Nat) : Array Nat :=
  (dbgTraceIfShared "copied: someone else still holds this array" a).set! 0 99

theorem setFirst_size (a : Array Nat) : (setFirst a).size = a.size := by
  simp [setFirst, dbgTraceIfShared]

def refDemo : IO Unit := do
  let r ← IO.mkRef 0
  let r2 := r
  r2.set 5
  IO.println s!"r = {← r.get}"

def main (args : List String) : IO Unit := do
  let n := args.length + 3
  let a := Array.range n
  let b := setFirst a
  IO.println s!"unique: b = {b}"
  let c := Array.range n
  let d := setFirst c
  IO.println s!"shared: c = {c}, d = {d}"
  refDemo
