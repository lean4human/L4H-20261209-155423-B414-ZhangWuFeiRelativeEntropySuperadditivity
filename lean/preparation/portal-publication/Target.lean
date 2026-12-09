import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.SpecialFunctions.ContinuousFunctionalCalculus.ExpLog.Basic
import Mathlib.LinearAlgebra.UnitaryGroup

open scoped BigOperators ComplexOrder CStarAlgebra MatrixOrder

/-- A positive semidefinite complex matrix of trace one. -/
def ZhangWuFei.DensityState (n : Type*) [Fintype n] [DecidableEq n] :=
  {ρ : CStarMatrix n n ℂ // 0 ≤ ρ ∧ Matrix.trace ρ = 1}

/-- Trace out the first subsystem, retaining the second. -/
noncomputable def ZhangWuFei.traceOutA {A B : Type*} [Fintype A]
    (M : Matrix (A × B) (A × B) ℂ) : Matrix B B ℂ :=
  fun i j => ∑ k, M (k, i) (k, j)

/-- Trace out the second subsystem, retaining the first. -/
noncomputable def ZhangWuFei.traceOutB {A B : Type*} [Fintype B]
    (M : Matrix (A × B) (A × B) ℂ) : Matrix A A ℂ :=
  fun i j => ∑ k, M (i, k) (j, k)

noncomputable def ZhangWuFei.conjugate {n : Type*} [Fintype n] [DecidableEq n]
    (U M : Matrix n n ℂ) : CStarMatrix n n ℂ :=
  CStarMatrix.ofMatrix (U * M * star U)

/-- Quantum relative entropy in nats on density matrices with positive definite reference. -/
noncomputable def ZhangWuFei.relativeEntropy {n : Type*} [Fintype n] [DecidableEq n]
    (ρ σ : CStarMatrix n n ℂ) : ℝ :=
  (Matrix.trace (ρ * (CFC.log ρ - CFC.log σ))).re

open ZhangWuFei (DensityState traceOutA traceOutB conjugate relativeEntropy)

/-- Zhang, Wu and Fei, arXiv:1210.4720v4, p. 6, §4, conjecture (4.2). -/
def wishpool_target_prop : Prop :=
  ∀ (a b : ℕ) (ρ σ : DensityState (Fin a × Fin b)),
    (CStarMatrix.ofMatrix.symm σ.1).PosDef →
      ∃ (UAB : Matrix (Fin a × Fin b) (Fin a × Fin b) ℂ)
        (_hAB : UAB ∈ Matrix.unitaryGroup (Fin a × Fin b) ℂ)
        (UA : Matrix (Fin a) (Fin a) ℂ) (_hA : UA ∈ Matrix.unitaryGroup (Fin a) ℂ)
        (UB : Matrix (Fin b) (Fin b) ℂ) (_hB : UB ∈ Matrix.unitaryGroup (Fin b) ℂ),
        let ρAB := CStarMatrix.ofMatrix.symm ρ.1
        let σAB := CStarMatrix.ofMatrix.symm σ.1
        relativeEntropy (conjugate UA (traceOutB ρAB)) (CStarMatrix.ofMatrix (traceOutB σAB)) +
            relativeEntropy (conjugate UB (traceOutA ρAB)) (CStarMatrix.ofMatrix (traceOutA σAB)) ≤
          relativeEntropy (conjugate UAB ρAB) σ.1
