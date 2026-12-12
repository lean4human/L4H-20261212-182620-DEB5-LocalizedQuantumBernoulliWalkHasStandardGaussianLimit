import Mathlib

open MeasureTheory
open scoped BigOperators BoundedContinuousFunction Topology

def wishpool_target_prop : Prop :=
  let Coin := lp (fun _ : Finset ℕ => ℂ) (2 : ENNReal)
  ∀ φ : Coin, ‖φ‖ = 1 →
    ∃ Φ : ℕ → ℤ → Coin,
      (∀ x : ℤ, Φ 0 x = if x = 0 then φ else 0) ∧
      (∀ (n : ℕ) (x : ℤ) (σ : Finset ℕ),
        Φ (n + 1) x σ =
          (1 / 2 : ℂ) * (Φ n (x - 1) (symmDiff σ {n}) + Φ n (x - 1) σ) +
          (1 / 2 : ℂ) * (Φ n (x + 1) (symmDiff σ {n}) - Φ n (x + 1) σ)) ∧
      (let μ : ℕ → Measure ℝ := fun n =>
        ∑ x ∈ Finset.Icc (-(n : ℤ)) n,
          ENNReal.ofReal (‖Φ n x‖ ^ 2) • Measure.dirac ((x : ℝ) / Real.sqrt n)
       ∀ f : ℝ →ᵇ ℝ,
         Filter.Tendsto (fun n : ℕ => ∫ y, f y ∂(μ n)) Filter.atTop
           (𝓝 (∫ y, f y ∂(ProbabilityTheory.gaussianReal 0 1))))
