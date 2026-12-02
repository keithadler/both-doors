import Mathlib
open Lean in
#eval show CoreM Unit from do
  let env ← getEnv
  IO.println s!"whole environment after import Mathlib: {env.constants.toList.length} constants, {env.header.moduleNames.size} modules"
