-- Lesson 1.26 Three kinds of pair: Subtype, Sigma, Exists. Core Lean, no imports.
-- Meant to report 3 errors: `getIt`, `#eval chosen`, and `chosen = 3 := rfl`.
def Pos := { n : Nat // 0 < n }
def three : Pos := ⟨3, by decide⟩

#eval three.val
#check three.property

def someVec : (n : Nat) × Vector Nat n := ⟨2, #v[7, 8]⟩
#eval someVec.1
#eval someVec.2

theorem ex : ∃ n : Nat, 0 < n := ⟨3, by decide⟩

def getIt : Nat := match ex with      -- expected error
  | ⟨n, _⟩ => n

theorem useIt : ∃ m : Nat, 1 < m := match ex with
  | ⟨n, hn⟩ => ⟨n + 1, Nat.succ_lt_succ hn⟩

noncomputable def chosen : Nat := Classical.choose ex
theorem chosen_pos : 0 < chosen := Classical.choose_spec ex

#print axioms chosen_pos
#eval chosen                          -- expected error
example : chosen = 3 := rfl           -- expected error

example : (⟨3, by decide⟩ : Pos) = ⟨3, Nat.succ_pos 2⟩ := rfl
