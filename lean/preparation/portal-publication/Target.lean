import Mathlib.Analysis.Complex.Order
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.TensorProduct.Basis

open scoped ComplexOrder Matrix

abbrev GraydonQutritMatrix := Matrix (Fin 3) (Fin 3) ℂ
abbrev GraydonQutritMap := GraydonQutritMatrix →ₗ[ℂ] GraydonQutritMatrix

/-- `Phi ⊗ id` on matrices for the qutrit and an `n`-dimensional auxiliary system. -/
noncomputable def graydonQutritAmplification (Phi : GraydonQutritMap) (n : ℕ) :
    Matrix (Fin 3 × Fin n) (Fin 3 × Fin n) ℂ →ₗ[ℂ]
      Matrix (Fin 3 × Fin n) (Fin 3 × Fin n) ℂ :=
  let tensorBasis := (Matrix.stdBasis ℂ (Fin 3) (Fin 3)).tensorProduct
    (Matrix.stdBasis ℂ (Fin n) (Fin n))
  let tensorMatrix := LinearMap.toMatrix tensorBasis tensorBasis
    (TensorProduct.map Phi (LinearMap.id :
      Matrix (Fin n) (Fin n) ℂ →ₗ[ℂ] Matrix (Fin n) (Fin n) ℂ))
  let reindex := Equiv.prodProdProdComm (Fin 3) (Fin 3) (Fin n) (Fin n)
  let matrixBasis := Matrix.stdBasis ℂ (Fin 3 × Fin n) (Fin 3 × Fin n)
  Matrix.toLin matrixBasis matrixBasis (Matrix.reindex reindex reindex tensorMatrix)

def graydonQutritCPTP (Phi : GraydonQutritMap) : Prop :=
  (∀ (n : ℕ) ⦃X : Matrix (Fin 3 × Fin n) (Fin 3 × Fin n) ℂ⦄,
    X.PosSemidef → (graydonQutritAmplification Phi n X).PosSemidef) ∧
  ∀ X, Matrix.trace (Phi X) = Matrix.trace X

/-- The normalized Choi state in output-first coordinates, Eq. (2). -/
noncomputable def graydonQutritChoi (Phi : GraydonQutritMap) :
    Matrix (Fin 3 × Fin 3) (Fin 3 × Fin 3) ℂ :=
  (((3 : ℕ) : ℂ)⁻¹) •
    (fun p q : Fin 3 × Fin 3 => Phi (Matrix.single p.2 q.2 1) p.1 q.1)

/-- The column vector of the identity matrix in the same coordinates. -/
def graydonQutritColIdentity (p : Fin 3 × Fin 3) : ℂ :=
  if p.1 = p.2 then 1 else 0

def graydonQutritStochastic (Phi : GraydonQutritMap) : Prop :=
  graydonQutritCPTP Phi ∧ ∃ lam : ℝ, 0 < lam ∧ lam ≤ 1 ∧
    graydonQutritChoi Phi *ᵥ graydonQutritColIdentity = (lam : ℂ) • graydonQutritColIdentity

/-- Graydon–Skanes-Norman–Wallman, arXiv:2201.07156v1, §II, p. 2. -/
def wishpool_target_prop : Prop :=
  ∀ Phi : GraydonQutritMap, graydonQutritStochastic Phi → Phi 1 = 1
