
import CollisionNoncollision
import verification.TailCollisionHandoff
import SineBetaDLR.HuaPickrellNativeLimit
import CollisionNoncollision.PositiveTimeHitting

open CollisionNoncollision MeasureTheory Set
open scoped ENNReal

example (μ : Law) (h : Assumption11 μ) :
    capacity μ collision = 0 ∧
      (QuasiRegular μ → Nonempty (ProperlyAssociatedDiffusion μ) ∧
        ∀ X : ProperlyAssociatedDiffusion μ,
          capacity μ {γ | hitProbability X collision γ ≠ 0} = 0) :=
  theorem12 μ h

example (μ : Law) (h : Assumption13 μ) :
    Closable μ ∧ 0 < capacity μ collision ∧
      (QuasiRegular μ → Nonempty (ProperlyAssociatedDiffusion μ) ∧
        ∀ X : ProperlyAssociatedDiffusion μ,
          0 < mixedHitProbability X collision ∧
            (Irreducible μ → capacity μ {γ | hitProbability X collision γ ≠ 1} = 0)) :=
  theorem14 μ h

/-- Proposition 2.3 in the paper's arbitrary-interval notation. -/
private theorem intervalCollision_capacity_zero (μ : Law) (h : Assumption11 μ) (a b : ℝ) :
    capacity μ {θ | ∃ x ∈ Ioo a b, 2 ≤ θ.measure {x}} = 0 := by
  let R := max |a| |b| + 1
  have hsub : {θ : Configuration | ∃ x ∈ Ioo a b, 2 ≤ θ.measure {x}} ⊆
      localizedCollision R := by
    rintro θ ⟨x, hx, hmass⟩
    refine ⟨x, ?_, hmass⟩
    change -R < x ∧ x < R
    have ha : |a| ≤ max |a| |b| := le_max_left _ _
    have hb : |b| ≤ max |a| |b| := le_max_right _ _
    exact ⟨(show -R < a by dsimp [R]; linarith [neg_abs_le a]).trans hx.1,
      hx.2.trans (show b < R by dsimp [R]; linarith [le_abs_self b])⟩
  exact le_antisymm ((capacity_mono μ hsub).trans_eq
    (localizedCollision_capacity_zero h R)) bot_le

-- Lemma 3.1 on the original common core and each positive real radius.
example (μ : Law) (p : SectorDensities) (h : SectorRegularity μ p) :
    Closable μ ∧ ∀ r : ℝ, 0 < r → WindowClosable μ r :=
  ⟨closable_of_sectorRegularity h, fun _ hr => windowClosable_of_sectorRegularity h hr⟩

example (μ : Law) (r : ℝ) (hr : 0 < r) (f : Configuration → ℝ) (e : ℝ≥0∞)
    (he : HasClosedEnergy μ f e) :
    ∃ e_r : ℝ≥0∞, e_r ≤ e ∧ HasClosedWindowEnergy μ r f e_r :=
  he.window hr

example (μ : Law) (h : Assumption11 μ ∨ Assumption13 μ) (X : ProperlyAssociatedDiffusion μ) :
    mixedHitProbability X collision =
      ((μ : Measure Configuration).bind X.laws) (hitsPositiveTime collision) :=
  mixedHitProbability_eq_positiveTime_of_measure_eq_zero X measurableSet_collision
    (h.elim collision_measure_eq_zero_of_assumption11 collision_measure_eq_zero_of_assumption13)

#print axioms CollisionNoncollision.theorem12
#print axioms CollisionNoncollision.theorem14
#print axioms intervalCollision_capacity_zero

#print axioms CollisionNoncollision.theorem15
#print axioms CollisionNoncollision.sineBeta_collision_qe_dichotomy_of_checked_tail
