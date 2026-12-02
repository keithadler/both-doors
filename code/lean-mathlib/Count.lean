import Mathlib
open Lean in
#eval show CoreM Unit from do
  let env ← getEnv
  let mut all := 0; let mut thm := 0; let mut defn := 0; let mut other := 0
  let mut thmUser := 0; let mut defUser := 0
  for (n, ci) in env.constants.toList do
    let some idx := env.getModuleIdxFor? n | continue
    let m := env.header.moduleNames[idx.toNat]!
    if m.getRoot != `Mathlib then continue
    all := all + 1
    let user := !n.isInternalDetail
    match ci with
    | .thmInfo _ => thm := thm + 1; if user then thmUser := thmUser + 1
    | .defnInfo _ => defn := defn + 1; if user then defUser := defUser + 1
    | _ => other := other + 1
  IO.println s!"Mathlib constants: {all}; theorems {thm} (non-internal {thmUser}); definitions {defn} (non-internal {defUser}); other {other}"
