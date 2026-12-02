-- Lesson 1.8, "One theorem instead of a test suite". Core Lean, no imports.
-- Meant to be accepted, with no errors.

/-- The midpoint as most people first write it, on 32-bit unsigned numbers. -/
def midNaive (lo hi : BitVec 32) : BitVec 32 := (lo + hi) / 2

/-- The midpoint written so it cannot overflow. -/
def midSafe (lo hi : BitVec 32) : BitVec 32 := lo + (hi - lo) / 2

-- The theorem: for EVERY pair with lo ≤ hi, the safe midpoint lies between them.
-- 2^64 pairs. No pair is ever run.
theorem midSafe_between (lo hi : BitVec 32) (h : lo ≤ hi) :
    lo ≤ midSafe lo hi ∧ midSafe lo hi ≤ hi := by
  have two : (2 : BitVec 32).toNat = 2 := rfl
  unfold midSafe
  simp only [BitVec.le_def, BitVec.toNat_add, BitVec.toNat_sub, BitVec.toNat_udiv, two] at h ⊢
  omega

-- The naive version is wrong, and Lean can show one input where it fails.
theorem midNaive_wrong : ∃ lo hi : BitVec 32, lo ≤ hi ∧ midNaive lo hi < lo :=
  ⟨3000000000, 4000000000, by decide, by decide⟩

#eval midNaive 3000000000 4000000000   -- what the naive code returns
#eval midSafe  3000000000 4000000000

-- Infinitely many test cases: every list, of every element type, of every length.
theorem reverse_reverse' {α : Type} (xs : List α) : xs.reverse.reverse = xs := by
  simp

#print axioms midSafe_between
#print axioms midNaive_wrong
#print axioms reverse_reverse'
