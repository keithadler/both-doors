theorem t : ∀ n : Fin 200, n * n % 4 ≠ 2 := by native_decide
#print axioms t
