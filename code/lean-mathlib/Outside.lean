import Mathlib

-- 1. A witness found outside Lean (extended Euclid, in Python); Lean only checks it.
example : ∃ x y : ℤ, 97 * x + 61 * y = 1 := ⟨-22, 35, by norm_num⟩

-- 2. A factorisation found outside by trial division; Lean checks one multiplication.
example : (1000036000099 : ℕ) = 1000003 * 1000033 := by norm_num

-- 3. Coefficients worked out on paper; Lean checks the algebra.
example (a b : ℚ) (h1 : a + b = 3) (h2 : a - b = 1) : a = 2 := by
  linear_combination (h1 + h2) / 2

-- 4. The same search done inside Lean, with no hint.
example : ∃ x y : ℤ, 97 * x + 61 * y = 1 := by decide
