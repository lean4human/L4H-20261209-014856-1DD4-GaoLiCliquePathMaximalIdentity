import Mathlib.Combinatorics.SimpleGraph.Hasse
import Mathlib.Combinatorics.SimpleGraph.LapMatrix
import Mathlib.Combinatorics.SimpleGraph.Prod

open scoped BigOperators

/-- The maximal stable configuration lies in the integer Laplacian image at sink `s`. -/
def GaoLiMaximalIdentityAt (i j : ℕ) (s : Fin i × Fin j) : Prop := by
  classical
  let G := (⊤ : SimpleGraph (Fin i)).boxProd (SimpleGraph.pathGraph j)
  exact ∃ f : {v : Fin i × Fin j // v ≠ s} → ℤ,
    ∀ v : {v : Fin i × Fin j // v ≠ s},
      (∑ w : {v : Fin i × Fin j // v ≠ s}, G.lapMatrix ℤ v.1 w.1 * f w) =
        (G.degree v.1 : ℤ) - 1

/-- Gao–Li Conjecture 6.4, in the equivalent reduced integer Laplacian formulation. -/
def wishpool_target_prop : Prop :=
  ∀ i j : ℕ, 2 ≤ i → 2 ≤ j →
    ((∀ s : Fin i × Fin j, GaoLiMaximalIdentityAt i j s) ↔ (i = 4 ∧ j = 2))
