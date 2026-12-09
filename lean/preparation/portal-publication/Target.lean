import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
import Mathlib.Data.Finset.Powerset

open scoped BigOperators

/-- Evaluate the ordinary domination polynomial by summing over all dominating subsets. -/
noncomputable def AlikhaniGriswoldMinusFour.dominationEvaluation {n : ℕ}
    (G : SimpleGraph (Fin n)) (x : ℤ) : ℤ := by
  classical
  let dominatingSets := Finset.univ.powerset.filter fun S : Finset (Fin n) =>
    ∀ v, v ∈ (S : Set (Fin n)) ∨ ∃ w ∈ (S : Set (Fin n)), G.Adj v w
  exact ∑ S ∈ dominatingSets, x ^ S.card

/-- Alikhani and Griswold, arXiv:2608.00109v1, §4, item 3. -/
def wishpool_target_prop : Prop :=
  ∀ N : ℕ, ∃ n : ℕ, N < n ∧ ∃ G : SimpleGraph (Fin n),
    G.Connected ∧ AlikhaniGriswoldMinusFour.dominationEvaluation G (-4) = 0
