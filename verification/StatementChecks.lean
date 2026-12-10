module

import CollisionNoncollision

open CollisionNoncollision MeasureTheory Set
open scoped ENNReal

#check (Assumption11 : Law → Prop)
#check (Assumption13 : Law → Prop)
#check (Theorem12 : Prop)
#check (Theorem14 : Prop)
#check (Theorem15 : Prop)

#print axioms Theorem12
#print axioms Theorem14
#print axioms Theorem15

private theorem repeatedPointMass (x : ℝ) :
    (SineBetaDLR.Configuration.ofTuple ![x, x]).measure {x} = 2 := by
  change (∑ i : Fin 2, Measure.dirac (![x, x] i)) {x} = 2
  rw [Measure.finsetSum_apply, Fin.sum_univ_two]
  simp [Measure.dirac_apply_of_mem (mem_singleton x), one_add_one_eq_two]

example (x : ℝ) : SineBetaDLR.Configuration.ofTuple ![x, x] ∈ collision :=
  ⟨x, (repeatedPointMass x).ge⟩

-- Both labels at a repeated location are available to the factorial sum.
example (x : ℝ) :
    let θ := SineBetaDLR.Configuration.ofTuple ![x, x]
    ∃ i j : Particle θ, i ≠ j ∧ position i = x ∧ position j = x := by
  let θ := SineBetaDLR.Configuration.ofTuple ![x, x]
  have hMass : θ.measure {x} = 2 := repeatedPointMass x
  have hCount : θ.count {x} = 2 := by
    unfold SineBetaDLR.Configuration.count
    rw [hMass]
    simp
  let i : Particle θ := ⟨(x, 0), by simp [hCount]⟩
  let j : Particle θ := ⟨(x, 1), by simp [hCount]⟩
  refine ⟨i, j, ?_, rfl, rfl⟩
  intro hij
  exact Nat.zero_ne_one (congrArg (fun p : Particle θ => p.val.2) hij)

-- The endpoint belongs to the zero-capacity branch.
example (h : Theorem15) (μ : Law) (hμ : SineBetaDLR.IsSineBeta 1 μ) :
    capacity μ collision = 0 := by
  obtain ⟨_, _, _, hCapacity, _, _⟩ := h 1 μ zero_lt_one hμ
  exact hCapacity.mpr le_rfl

-- The reference measure of the singleton remainder sector is one.
example : (volume : Measure (Tuple 0)) univ = 1 := by
  rw [MeasureTheory.Measure.volume_pi_eq_dirac (fun i : Fin 0 => i.elim0)]
  exact Measure.dirac_apply_of_mem (mem_univ _)

-- The core carrier and disintegration are linked to the pinned DLR exports.
example : StandardBorelSpace Configuration := inferInstance

example (r : ℝ) : Measurable (exterior r) :=
  SineBetaDLR.Configuration.measurable_restrict (measurableSet_window r).compl

example (μ : Law) (r : ℝ) :
    ProbabilityTheory.IsMarkovKernel (insideGivenOutside μ r) := by
  unfold insideGivenOutside
  infer_instance
