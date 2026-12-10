import Mathlib

open scoped MatrixOrder ComplexOrder

/-- The qubit labels traced out of the reduced state on A. -/
abbrev LiuGce.Outside {N : ℕ} (A : Finset (Fin N)) : Type :=
  {i : Fin N // i ∉ A}

/-- Combine a configuration on A and a configuration on its complement. -/
def LiuGce.join {N : ℕ} (A : Finset (Fin N))
    (x : A → Fin 2) (z : LiuGce.Outside A → Fin 2) : Fin N → Fin 2 :=
  (Equiv.piEquivPiSubtypeProd (· ∈ A) (fun _ => Fin 2)).symm (x, z)

/-- The partial trace of the pure-state density matrix over the complement of A. -/
noncomputable def LiuGce.reducedState {N : ℕ} (A : Finset (Fin N))
    (ψ : (Fin N → Fin 2) → ℂ) : Matrix (A → Fin 2) (A → Fin 2) ℂ :=
  fun x y => ∑ z : LiuGce.Outside A → Fin 2,
    ψ (LiuGce.join A x z) * star (ψ (LiuGce.join A y z))

/-- The trace of the real matrix power, with the empty subsystem contributing one. -/
noncomputable def LiuGce.powerTrace {N : ℕ} (K : ℝ)
    (ψ : (Fin N → Fin 2) → ℂ) (α : Finset (Fin N)) : ℝ :=
  if α = ∅ then 1 else (Matrix.trace (LiuGce.reducedState α ψ ^ K)).re

/-- Generalized concentratable entanglement as in Definition 1, Eq. (1). -/
noncomputable def LiuGce.gce {N : ℕ} (K : ℝ)
    (ψ : (Fin N → Fin 2) → ℂ) (s : Finset (Fin N)) : ℝ :=
  1 / (K - 1) * (1 - 1 / 2 ^ s.card * ∑ α ∈ s.powerset, LiuGce.powerTrace K ψ α)

/-- Subsystem monotonicity, Conjecture 6.1 of arXiv:2406.18517v1. -/
def wishpool_target_prop : Prop :=
  ∀ (N : ℕ) (ψ : (Fin N → Fin 2) → ℂ), ∑ w, ‖ψ w‖ ^ 2 = 1 →
    ∀ s' s : Finset (Fin N), s' ⊆ s → ∀ K : ℝ, 1 < K →
      LiuGce.gce K ψ s' ≤ LiuGce.gce K ψ s
