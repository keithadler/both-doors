import Mathlib
-- Examples behind the corrections applied to Segment 1 on 2 December 2026. Needs Mathlib.

-- Lesson 1.3: which number systems are quotients
#print ZMod
#print Rat
#print Real

-- Lesson 1.0a: ∑ and ∏ are not the Greek letters Σ and Π
#check ∑ i ∈ Finset.range 3, i
#check Σ n : ℕ, Fin n
#check Π n : ℕ, Fin n

-- Lesson 1.7: the clause `s ≠ 1` is redundant
#check @riemannZeta_one_ne_zero
theorem rh_clause_redundant :
    RiemannHypothesis ↔
      ∀ (s : ℂ), riemannZeta s = 0 → (¬∃ n : ℕ, s = -2 * (n + 1)) → s.re = 1 / 2 := by
  constructor
  · intro h s hs ht
    exact h s hs ht (by rintro rfl; exact riemannZeta_one_ne_zero hs)
  · intro h s hs ht _
    exact h s hs ht
#print axioms rh_clause_redundant

-- Lesson 1.2: the old name is taken under Mathlib; the new one is free
theorem imp_trans' {A B C : Prop} (f : A → B) (g : B → C) : A → C :=
  fun a => g (f a)
