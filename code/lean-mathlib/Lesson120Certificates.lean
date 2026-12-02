-- Lesson 1.20, "Checking, exhaustive search, and Gödel": a certificate and a wrong certificate.
-- Meant to report 1 error: the second example (unsolved goals ⊢ False).
import Mathlib

-- The certificate is the pair of factors. Checking it is one multiplication.
example : 1000036000099 = 1000003 * 1000033 := by norm_num

-- A wrong certificate is refused.
example : 1000036000099 = 1000003 * 1000037 := by norm_num
