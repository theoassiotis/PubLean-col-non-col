module

public import CollisionNoncollision.CompactNest
public import CollisionNoncollision.SeparatingCore

/-! Quasi-regularity of the closed form on the vague space of
configurations, including multiplicities. -/

@[expose] public section

namespace CollisionNoncollision

open Set

/-- The actual local core gives a compact nest, form-dense continuous
representatives and a countable separating family. This discharges all
three quasi-regularity conditions on the carrier. -/
theorem quasiRegular_of_closable {μ : Law} (hcl : Closable μ) : QuasiRegular μ := by
  obtain ⟨F, hF, hK⟩ := exists_compact_nest_of_closable hcl
  obtain ⟨g, hg, hsep⟩ := exists_countable_continuous_core_separating μ
  refine ⟨⟨F, hF, hK⟩, formDense_hasQuasiContinuousVersion hcl,
    (fun n => (g n).val), ∅, ?_, ⟨F, hF, empty_subset _⟩, ?_⟩
  · intro n
    exact ⟨⟨_, hasClosedEnergy_of_isCore (g n).property⟩, quasiContinuous_of_continuous (hg n)⟩
  · intro x _ y _ hxy
    exact hsep x y hxy

end CollisionNoncollision

end
