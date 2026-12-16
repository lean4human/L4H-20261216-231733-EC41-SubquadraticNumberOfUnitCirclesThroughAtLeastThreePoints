import Mathlib

def wishpool_target_prop : Prop :=
  let Plane := EuclideanSpace ℝ (Fin 2)
  ∀ ε : ℝ, 0 < ε →
    ∃ N : ℕ, ∀ P : Finset Plane, N ≤ P.card →
      let centers : Set Plane :=
        {c | 3 ≤ ({p : Plane | p ∈ P ∧ dist p c = 1} : Set Plane).ncard}
      centers.Finite ∧ (centers.ncard : ℝ) ≤ ε * (P.card : ℝ) ^ 2
