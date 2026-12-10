import verification.TailCollisionHandoff
import CollisionNoncollision.Statements

open CollisionNoncollision Set

namespace CollisionComparator

 
theorem sineBetaDichotomy :
  ∀ (β : ℝ) (μ : Law), 0 < β → SineBetaDLR.IsSineBeta β μ →
    Closable μ ∧ QuasiRegular μ ∧ Nonempty (ProperlyAssociatedDiffusion μ) ∧
    (capacity μ CollisionNoncollision.collision = 0 ↔ 1 ≤ β) ∧
    ((β < 1) → 0 < capacity μ CollisionNoncollision.collision) ∧
    ∀ X : ProperlyAssociatedDiffusion μ,
      (QuasiEverywhere μ (fun γ => hitProbability X CollisionNoncollision.collision γ = 0) ↔ 1 ≤ β) ∧
        ((β < 1) → 0 < mixedHitProbability X CollisionNoncollision.collision) := by
  exact CollisionNoncollision.theorem15

 
theorem sineBetaTailUpgrade :
  ∀ (β : ℝ) (μ : Law), 0 < β → SineBetaDLR.IsSineBeta β μ →
    Nonempty (ProperlyAssociatedDiffusion μ) ∧
    (capacity μ CollisionNoncollision.collision = 0 ↔ 1 ≤ β) ∧
    ∀ X : ProperlyAssociatedDiffusion μ,
      (1 ≤ β → QuasiEverywhere μ (fun θ =>
        hitProbability X CollisionNoncollision.collision θ = 0)) ∧
      (β < 1 → 0 < capacity μ CollisionNoncollision.collision ∧
        QuasiEverywhere μ (fun θ => hitProbability X CollisionNoncollision.collision θ = 1)) := by
  intro β μ hβ hμ
  exact CollisionNoncollision.sineBeta_collision_qe_dichotomy_of_checked_tail hβ hμ

end CollisionComparator
