import CollisionNoncollision.MainTheorems
import CollisionNoncollision.Statements

open CollisionNoncollision Set

namespace CollisionComparator

 
theorem noncollision :
  ∀ μ : Law, Assumption11 μ →
    capacity μ CollisionNoncollision.collision = 0 ∧
      (QuasiRegular μ →
        Nonempty (ProperlyAssociatedDiffusion μ) ∧
          ∀ X : ProperlyAssociatedDiffusion μ,
            QuasiEverywhere μ (fun γ => hitProbability X CollisionNoncollision.collision γ = 0)) := by
  exact CollisionNoncollision.theorem12

 
theorem collision :
  ∀ μ : Law, Assumption13 μ →
    Closable μ ∧ 0 < capacity μ CollisionNoncollision.collision ∧
      (QuasiRegular μ →
        Nonempty (ProperlyAssociatedDiffusion μ) ∧
          ∀ X : ProperlyAssociatedDiffusion μ,
            0 < mixedHitProbability X CollisionNoncollision.collision ∧
              (Irreducible μ →
                QuasiEverywhere μ (fun γ => hitProbability X CollisionNoncollision.collision γ = 1))) := by
  exact CollisionNoncollision.theorem14

end CollisionComparator
