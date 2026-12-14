-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Dynamics.BernoulliNoiseWalkGaussianLimit

open D5.S3.Observer.Approximation.ReadoutUpdateCommutatorFactorization
open D5.S3.Quantum.Dynamics.BernoulliNoiseWalkGaussianLimit

@[reducible]
private noncomputable def BernoulliCoin := ObserverHilbertSpace (Finset ℕ)

private noncomputable def bernoulliMask (s : Set (Finset ℕ)) : BernoulliCoin →L[ℂ] BernoulliCoin := by
  classical
  exact diagonalOperator
    ⟨s.indicator (fun _ => (1 : ℂ)),
      (one_memℓp_infty : Memℓp (fun _ : Finset ℕ => (1 : ℂ)) ⊤).mono'
        (fun σ => by by_cases h : σ ∈ s <;> simp [h])⟩

private theorem bernoulliMask_apply (s : Set (Finset ℕ)) (φ : BernoulliCoin)
    (σ : Finset ℕ) : bernoulliMask s φ σ = s.indicator φ σ := by
  classical
  rw [bernoulliMask, diagonalOperator_apply]
  simpa only [one_mul] using
    (Set.indicator_mul_left (i := σ) s (fun _ => (1 : ℂ)) φ).symm

@[reducible]
private noncomputable def bernoulliFlip (k : ℕ) : BernoulliCoin →L[ℂ] BernoulliCoin :=
  ((updateLinearIsometryEquiv
    ((symmDiff_left_involutive ({k} : Finset ℕ)).toPerm _)).toLinearIsometry).toContinuousLinearMap

private theorem bernoulliFlip_apply (k : ℕ) (φ : BernoulliCoin) (σ : Finset ℕ) :
    bernoulliFlip k φ σ = φ (symmDiff σ {k}) := by
  exact updateLinearIsometryEquiv_apply
    ((symmDiff_left_involutive ({k} : Finset ℕ)).toPerm _) φ σ

private theorem bernoulliCreation_add_annihilation (k : ℕ) :
    creation k + annihilation k = bernoulliFlip k := by
  classical
  ext φ σ
  simp only [add_apply, lp.coeFn_add, Pi.add_apply]
  change
    bernoulliMask {τ : Finset ℕ | k ∈ τ} (bernoulliFlip k φ) σ +
      bernoulliMask {τ : Finset ℕ | k ∉ τ} (bernoulliFlip k φ) σ =
        bernoulliFlip k φ σ
  simp only [bernoulliMask_apply]
  exact Set.indicator_self_add_compl_apply {τ : Finset ℕ | k ∈ τ} (bernoulliFlip k φ) σ

theorem wishpool_solution : wishpool_target_prop := by
  dsimp only [wishpool_target_prop]
  intro φ hφ
  refine ⟨walk φ, ?_, ?_, ?_⟩
  · intro x
    rfl
  · intro n x σ
    change (R n (walk φ n (x - 1)) + L n (walk φ n (x + 1))) σ = _
    simp only [R, L, bernoulliCreation_add_annihilation, add_apply, sub_apply, smul_apply,
      ContinuousLinearMap.id_apply, lp.coeFn_add, lp.coeFn_sub, lp.coeFn_smul,
      Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, bernoulliFlip_apply]
  · exact result φ hφ
