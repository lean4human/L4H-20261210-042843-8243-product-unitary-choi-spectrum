-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.QuantumChannels.ProductUnitaryChoiSpectrum

open Matrix
open scoped BigOperators Kronecker
open D5.S3.Quantum.Foundation.FiniteKrausChannel.PhyslibLeaf
open D5.S3.Quantum.QuantumChannels.ProductUnitaryChoiSpectrum

private theorem puChoiKronOnUnits (n₁ n₂ : ℕ) (M₁ : MatrixMap (Fin n₁) (Fin n₁) ℂ)
    (M₂ : MatrixMap (Fin n₂) (Fin n₂) ℂ) (p q : Fin n₁ × Fin n₂) :
    MatrixMap.kron M₁ M₂ (Matrix.single p q 1) =
      M₁ (Matrix.single p.1 q.1 1) ⊗ₖ M₂ (Matrix.single p.2 q.2 1) := by
  rcases p with ⟨i, k⟩
  rcases q with ⟨j, l⟩
  apply Matrix.ext
  rintro ⟨a, c⟩ ⟨b, d⟩
  simp only [kroneckerMap_apply]
  rw [MatrixMap.kron_def]
  simp only [Matrix.single_apply, Prod.mk.injEq]
  rw [Finset.sum_eq_single i (fun x _ hx => by simp [Ne.symm hx]) (by simp)]
  rw [Finset.sum_eq_single j (fun x _ hx => by simp [Ne.symm hx]) (by simp)]
  rw [Finset.sum_eq_single k (fun x _ hx => by simp [Ne.symm hx]) (by simp)]
  rw [Finset.sum_eq_single l (fun x _ hx => by simp [Ne.symm hx]) (by simp)]
  simp

theorem wishpool_solution : wishpool_target_prop := by
  intro n₁ n₂ hn₁ hn₂ l₀₁ l₁₀ l₁₁
  have h := D5.S3.Quantum.QuantumChannels.ProductUnitaryChoiSpectrum.result
  unfold D5.S3.Quantum.QuantumChannels.ProductUnitaryChoiSpectrum.claim at h
  simpa only [phi, LinearMap.add_apply, LinearMap.smul_apply, puChoiKronOnUnits,
    D5.S3.Quantum.QuantumChannels.ProductUnitaryChoiSpectrum.compl,
    LinearMap.sub_apply, LinearMap.id_apply, depol, LinearMap.coe_mk, AddHom.coe_mk,
    puChoiImageOnUnit, puChoiDepolarizingPart, puChoiTracelessPart] using
    h n₁ n₂ hn₁ hn₂ l₀₁ l₁₀ l₁₁
