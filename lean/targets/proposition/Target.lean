import Mathlib

universe u

/-- All two-coordinate faces have a common sum. -/
def BhargavaFaceMagic.FaceMagic {R : Type u} [Ring R] (n : ℕ) (f : Finset (Fin n) → R) : Prop :=
  ∃ C : R, ∀ (S : Finset (Fin n)) (i j : Fin n),
    i ∉ S → j ∉ S → i ≠ j →
      f S + f (insert i S) + f (insert j S) + f (insert i (insert j S)) = C

/-- The submodule of arrays satisfying the face-sum condition. -/
def BhargavaFaceMagic.faceMagicModule {R : Type u} [Ring R] (n : ℕ) :
    Submodule R (Finset (Fin n) → R) where
  carrier := {f | BhargavaFaceMagic.FaceMagic n f}
  zero_mem' := by
    refine ⟨0, ?_⟩
    intro S i j hi hj hij
    simp
  add_mem' := by
    rintro f g ⟨C, hC⟩ ⟨D, hD⟩
    refine ⟨C + D, ?_⟩
    intro S i j hi hj hij
    calc
      (f + g) S + (f + g) (insert i S) + (f + g) (insert j S) +
          (f + g) (insert i (insert j S)) =
        (f S + f (insert i S) + f (insert j S) + f (insert i (insert j S))) +
          (g S + g (insert i S) + g (insert j S) + g (insert i (insert j S))) := by
            simp only [Pi.add_apply]
            abel
      _ = C + D := by rw [hC S i j hi hj hij, hD S i j hi hj hij]
  smul_mem' := by
    intro r f ⟨C, hC⟩
    refine ⟨r • C, ?_⟩
    intro S i j hi hj hij
    simpa only [Pi.smul_apply, smul_add] using
      congrArg (fun z : R => r • z) (hC S i j hi hj hij)

/-- Bhargava's module structure question in positive even characteristic. -/
def wishpool_target_prop : Prop :=
  ∀ (R : Type u) [Ring R] (c : ℕ) [CharP R c], 0 < c → Even c →
    Nonempty (BhargavaFaceMagic.faceMagicModule (R := R) 0 ≃ₗ[R] R) ∧
    Nonempty (BhargavaFaceMagic.faceMagicModule (R := R) 1 ≃ₗ[R] R × R) ∧
    ∀ n : ℕ, 2 ≤ n →
      Nonempty (BhargavaFaceMagic.faceMagicModule (R := R) n ≃ₗ[R] R × (Fin n → R) × R)
