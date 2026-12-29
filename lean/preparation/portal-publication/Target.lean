import Mathlib

def finiteT0QuasiMetric (X : Type) (d : X → X → ℝ) : Prop :=
  (∀ x y, 0 ≤ d x y) ∧ (∀ x, d x x = 0) ∧
  (∀ x y z, d x z ≤ d x y + d y z) ∧
  (∀ x y, d x y = 0 → d y x = 0 → x = y)

def finitePenchant {X : Type} [Fintype X] (d : X → X → ℝ) (x : X) : ℝ :=
  ∑ y : X, (d x y - d y x)

def wishpool_target_prop : Prop :=
  ∀ (d : Fin 3 → Fin 3 → ℝ), finiteT0QuasiMetric (Fin 3) d →
    (∀ x, finitePenchant d x = 0) → ∀ x y, d x y = d y x
