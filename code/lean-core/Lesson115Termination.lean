-- Lesson 1.15, section "Termination: four levels". Core Lean, no imports.
-- Meant to report 6 errors: gcd' by rfl, collatz, two on collatzP, bogus, and the unsafe theorem.
def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

example : fact 5 = 120 := rfl

def gcd' : Nat → Nat → Nat
  | a, 0 => a
  | a, b + 1 => gcd' (b + 1) (a % (b + 1))
termination_by _ b => b
decreasing_by exact Nat.mod_lt _ (Nat.succ_pos _)

#eval gcd' 12 18
example : gcd' 12 18 = 6 := rfl     -- expected error
example : gcd' 12 18 = 6 := by decide +kernel
theorem gcd'_zero (a : Nat) : gcd' a 0 = a := by simp [gcd']

def collatz (n : Nat) : Nat :=      -- expected error
  if n ≤ 1 then 0
  else if n % 2 = 0 then 1 + collatz (n / 2)
  else 1 + collatz (3 * n + 1)

partial def collatzP (n : Nat) : Nat :=
  if n ≤ 1 then 0
  else if n % 2 = 0 then 1 + collatzP (n / 2)
  else 1 + collatzP (3 * n + 1)

#eval collatzP 27
example : collatzP 1 = 0 := rfl                -- expected error
example : collatzP 1 = 0 := by simp [collatzP] -- expected error

partial def bogus (n : Nat) : Fin 0 := bogus (n + 1)   -- expected error

unsafe def peek (a : Array Nat) : USize := ptrAddrUnsafe a
theorem t : True := by                         -- expected error
  have := peek #[1]
  trivial

def collatzF : Nat → Nat → Option Nat
  | 0, _ => none
  | fuel + 1, n =>
    if n ≤ 1 then some 0
    else if n % 2 = 0 then (collatzF fuel (n / 2)).map (· + 1)
    else (collatzF fuel (3 * n + 1)).map (· + 1)

#eval collatzF 1000 27
example : collatzF 1000 27 = some 111 := by decide +kernel
