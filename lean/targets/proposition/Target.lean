import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Fintype.Sum
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.LinearIndependent.Basic

open scoped BigOperators

private instance houZhaoTernaryPrime : Fact (Nat.Prime 3) := ⟨by decide⟩

/-- The `n`-dimensional coordinate space over the ternary field. -/
abbrev HouZhaoTernaryCode.V (n : ℕ) := Fin n → ZMod 3

/-- The sum on every affine `s`-plane is nonzero. -/
def HouZhaoTernaryCode.SumFree {n : ℕ} (s : ℕ) (f : HouZhaoTernaryCode.V n → HouZhaoTernaryCode.V n) : Prop :=
  ∀ (a : HouZhaoTernaryCode.V n) (u : Fin s → HouZhaoTernaryCode.V n), LinearIndependent (ZMod 3) u →
    (∑ c : Fin s → ZMod 3, f (a + ∑ i, c i • u i)) ≠ 0

/-- The reduced monomials of total degree at most `2 * s - 1`. -/
abbrev HouZhaoTernaryCode.Monomials (n s : ℕ) :=
  {e : Fin n → Fin 3 // ∑ i, (e i).val ≤ 2 * s - 1}

/-- The Reed–Muller evaluation rows followed by the coordinate rows of `f`. -/
def HouZhaoTernaryCode.parityMatrix (n s : ℕ)
    (f : HouZhaoTernaryCode.V n → HouZhaoTernaryCode.V n) :
    Matrix (HouZhaoTernaryCode.Monomials n s ⊕ Fin n) (HouZhaoTernaryCode.V n) (ZMod 3) :=
  fun r x => match r with
  | .inl e => ∏ i, x i ^ (e.val i).val
  | .inr i => f x i

/-- The parity-check linear map whose kernel is `C_s(f)`. -/
def HouZhaoTernaryCode.parityCheck (n s : ℕ)
    (f : HouZhaoTernaryCode.V n → HouZhaoTernaryCode.V n) :
    (HouZhaoTernaryCode.V n → ZMod 3) →ₗ[ZMod 3]
      ((HouZhaoTernaryCode.Monomials n s ⊕ Fin n) → ZMod 3) :=
  (HouZhaoTernaryCode.parityMatrix n s f).mulVecLin

/-- The dimension of `C_s(f)` over the ternary field. -/
noncomputable def HouZhaoTernaryCode.codeDim (n s : ℕ)
    (f : HouZhaoTernaryCode.V n → HouZhaoTernaryCode.V n) : ℕ :=
  Module.finrank (ZMod 3) (LinearMap.ker (HouZhaoTernaryCode.parityCheck n s f))

/-- Hou–Zhao, arXiv:2609.31489v1, §4.2, p. 14, dimension independence at `q = 3`. -/
def wishpool_target_prop : Prop :=
  ∀ n s : ℕ, 2 ≤ n → 1 ≤ s → s ≤ n - 1 →
    ∀ f g : HouZhaoTernaryCode.V n → HouZhaoTernaryCode.V n,
      HouZhaoTernaryCode.SumFree s f → HouZhaoTernaryCode.SumFree s g →
        HouZhaoTernaryCode.codeDim n s f = HouZhaoTernaryCode.codeDim n s g
