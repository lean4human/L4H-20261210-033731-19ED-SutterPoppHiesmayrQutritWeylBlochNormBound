import Mathlib

open Matrix
open scoped BigOperators ComplexOrder Kronecker

noncomputable def TwoQutritWeylBloch.omega : ℂ :=
  Complex.exp (2 * Real.pi * Complex.I / 3)

noncomputable def TwoQutritWeylBloch.W (k l : Fin 3) : Matrix (Fin 3) (Fin 3) ℂ :=
  fun j c => if c = j + l then TwoQutritWeylBloch.omega ^ (j.val * k.val) else 0

noncomputable def TwoQutritWeylBloch.bloch
    (ρ : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ) (i j k l : Fin 3) : ℂ :=
  (ρ * (TwoQutritWeylBloch.W i j ⊗ₖ TwoQutritWeylBloch.W k l)ᴴ).trace

noncomputable def TwoQutritWeylBloch.l1
    (ρ : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ) : ℝ :=
  ∑ i, ∑ j, ∑ k, ∑ l, ‖TwoQutritWeylBloch.bloch ρ i j k l‖

def TwoQutritWeylBloch.IsSeparable
    (ρ : Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ) : Prop :=
  ∃ (n : ℕ) (p : Fin n → ℝ)
    (σ τ : Fin n → Matrix (Fin 3) (Fin 3) ℂ),
    (∀ t, 0 ≤ p t) ∧
      (∑ t, p t = 1) ∧
      (∀ t, ((σ t).PosSemidef ∧ (σ t).trace = 1) ∧
        ((τ t).PosSemidef ∧ (τ t).trace = 1)) ∧
      ρ = ∑ t, (p t : ℂ) • (σ t ⊗ₖ τ t)

def wishpool_target_prop : Prop :=
  (∀ ρ, TwoQutritWeylBloch.IsSeparable ρ → TwoQutritWeylBloch.l1 ρ ≤ 25) ∧
    (∃ ρ, TwoQutritWeylBloch.IsSeparable ρ ∧ TwoQutritWeylBloch.l1 ρ = 25) ∧
    (∃ ψ : Fin 3 × Fin 3 → ℂ,
      star ψ ⬝ᵥ ψ = 1 ∧ 25 < TwoQutritWeylBloch.l1 (vecMulVec ψ (star ψ)))
