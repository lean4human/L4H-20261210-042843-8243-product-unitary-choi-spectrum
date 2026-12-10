import Mathlib

open Matrix Polynomial
open scoped BigOperators Kronecker

/-- The projection onto the scalar matrices in a single factor. -/
noncomputable def puChoiDepolarizingPart (n : ℕ) (A : Matrix (Fin n) (Fin n) ℂ) :
    Matrix (Fin n) (Fin n) ℂ :=
  (A.trace / n) • (1 : Matrix (Fin n) (Fin n) ℂ)

/-- The projection onto the traceless matrices in a single factor. -/
noncomputable def puChoiTracelessPart (n : ℕ) (A : Matrix (Fin n) (Fin n) ℂ) :
    Matrix (Fin n) (Fin n) ℂ :=
  A - puChoiDepolarizingPart n A

/-- The image of a product matrix unit under the four weighted sector projections. -/
noncomputable def puChoiImageOnUnit (n₁ n₂ : ℕ) (l₀₁ l₁₀ l₁₁ : ℂ)
    (p q : Fin n₁ × Fin n₂) : Matrix (Fin n₁ × Fin n₂) (Fin n₁ × Fin n₂) ℂ :=
  let A := Matrix.single p.1 q.1 (1 : ℂ)
  let B := Matrix.single p.2 q.2 (1 : ℂ)
  (puChoiDepolarizingPart n₁ A ⊗ₖ puChoiDepolarizingPart n₂ B) +
    l₀₁ • (puChoiDepolarizingPart n₁ A ⊗ₖ puChoiTracelessPart n₂ B) +
    l₁₀ • (puChoiTracelessPart n₁ A ⊗ₖ puChoiDepolarizingPart n₂ B) +
    l₁₁ • (puChoiTracelessPart n₁ A ⊗ₖ puChoiTracelessPart n₂ B)

/-- Remark V.2 and Lemma V.8 of García-Velo and Ibort, expressed with algebraic multiplicities. -/
def wishpool_target_prop : Prop :=
  ∀ n₁ n₂ : ℕ, 1 ≤ n₁ → 1 ≤ n₂ → ∀ l₀₁ l₁₀ l₁₁ : ℂ,
    (∑ p : Fin n₁ × Fin n₂, ∑ q : Fin n₁ × Fin n₂,
        Matrix.single p q (1 : ℂ) ⊗ₖ puChoiImageOnUnit n₁ n₂ l₀₁ l₁₀ l₁₁ p q).charpoly =
      (X - C ((1 + ((n₂ : ℂ) ^ 2 - 1) * l₀₁ + ((n₁ : ℂ) ^ 2 - 1) * l₁₀ +
          ((n₁ : ℂ) ^ 2 - 1) * ((n₂ : ℂ) ^ 2 - 1) * l₁₁) / ((n₁ : ℂ) * n₂))) *
      (X - C ((1 + ((n₂ : ℂ) ^ 2 - 1) * l₀₁ - l₁₀ - ((n₂ : ℂ) ^ 2 - 1) * l₁₁) /
          ((n₁ : ℂ) * n₂))) ^ (n₁ ^ 2 - 1) *
      (X - C ((1 - l₀₁ + ((n₁ : ℂ) ^ 2 - 1) * l₁₀ - ((n₁ : ℂ) ^ 2 - 1) * l₁₁) /
          ((n₁ : ℂ) * n₂))) ^ (n₂ ^ 2 - 1) *
      (X - C ((1 - l₀₁ - l₁₀ + l₁₁) / ((n₁ : ℂ) * n₂))) ^ ((n₁ ^ 2 - 1) * (n₂ ^ 2 - 1))
