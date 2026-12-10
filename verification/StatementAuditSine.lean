import verification.TailCollisionHandoff
import SineBetaDLR.HuaPickrellNativeLimit

open CollisionNoncollision MeasureTheory Set

example (β : ℝ) (hβ : 0 < β) (μ : Law) (hμ : SineBetaDLR.IsSineBeta β μ) :
    Closable μ ∧ QuasiRegular μ ∧ Nonempty (ProperlyAssociatedDiffusion μ) ∧
      (capacity μ collision = 0 ↔ 1 ≤ β) ∧ (β < 1 → 0 < capacity μ collision) ∧
      ∀ X : ProperlyAssociatedDiffusion μ,
        (capacity μ {γ | hitProbability X collision γ ≠ 0} = 0 ↔ 1 ≤ β) ∧
          (β < 1 → 0 < mixedHitProbability X collision) :=
  theorem15 β μ hβ hμ

-- The circular weak-limit definition is inhabited and determines one law.
private theorem uniqueSineLaw (β : ℝ) (hβ : 0 < β) :
    ∃! μ : Law, SineBetaDLR.IsSineBeta β μ := by
  obtain ⟨μ, hμ⟩ := SineBetaDLR.exists_isSineBeta β hβ
  exact ⟨μ, hμ, fun _ hν => hν.unique hμ⟩

-- A critical law and diffusion actually exist. The conclusion covers every version.
private theorem criticalSineAvoidance :
    ∃ μ : Law, SineBetaDLR.IsSineBeta 1 μ ∧ Nonempty (ProperlyAssociatedDiffusion μ) ∧
      capacity μ collision = 0 ∧ ∀ X : ProperlyAssociatedDiffusion μ,
        capacity μ {γ | hitProbability X collision γ ≠ 0} = 0 := by
  obtain ⟨μ, hμ, _⟩ := uniqueSineLaw 1 zero_lt_one
  obtain ⟨_, _, hX, hCap, _, hHit⟩ := theorem15 1 μ zero_lt_one hμ
  exact ⟨μ, hμ, hX, hCap.mpr le_rfl, fun X => (hHit X).1.mpr le_rfl⟩

-- The separate tail upgrade in Remark 1.6 is a capacity-q.e. statement.
example (β : ℝ) (hβ : 0 < β) (hsub : β < 1) (μ : Law)
    (hμ : SineBetaDLR.IsSineBeta β μ) (X : ProperlyAssociatedDiffusion μ) :
    capacity μ {γ | hitProbability X collision γ ≠ 1} = 0 :=
  (((sineBeta_collision_qe_dichotomy_of_checked_tail hβ hμ).2.2 X).2 hsub).2

#print axioms CollisionNoncollision.theorem15
#print axioms CollisionNoncollision.sineBeta_collision_qe_dichotomy_of_checked_tail
#print axioms uniqueSineLaw
#print axioms criticalSineAvoidance
