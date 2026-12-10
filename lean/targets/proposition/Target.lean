import Mathlib

/-- Permutations whose first two natural labels have equal parity. -/
private abbrev MatharA152661GoodPerm (n : ℕ) (h : 2 ≤ n) :=
  {p : Equiv.Perm (Fin n) //
    ((p ⟨0, by omega⟩).val + 1) % 2 = ((p ⟨1, by omega⟩).val + 1) % 2}

/-- The actual permutation count, with zero used for indices below two. -/
noncomputable def matharA152661Count (n : ℕ) : ℤ :=
  if h : 2 ≤ n then (Nat.card (MatharA152661GoodPerm n h) : ℤ) else 0

/-- Mathar's first recurrence, with signed coefficients and admissible indices. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 4 ≤ n →
    (3 - (n : ℤ)) * matharA152661Count n +
      2 * ((n : ℤ) - 2) * matharA152661Count (n - 1) +
      ((n : ℤ) - 1) * ((n : ℤ) - 2) * ((n : ℤ) - 3) * matharA152661Count (n - 2) = 0
