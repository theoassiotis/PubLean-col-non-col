import CollisionNoncollision

open CollisionNoncollision Filter MeasureTheory Set
open scoped ContDiff ENNReal Topology

example :
    ∃ C : ℝ, 0 < C ∧ ∀ ε : ℝ, 0 < ε → ε < 1 / 4 →
      ∃ h : ℝ → ℝ, ContDiff ℝ ∞ h ∧ HasCompactSupport h ∧
        (∀ t : ℝ, h (-t) = h t) ∧ (∀ t : ℝ, 0 ≤ h t ∧ h t ≤ 1) ∧
        (∀ t : ℝ, |t| ≤ ε / 2 → h t = 1) ∧
        tsupport h ⊆ {t : ℝ | |t| < Real.sqrt ε} ∧
        (∀ t : ℝ, |deriv h t| ≤ C / (max |t| ε * |Real.log ε|)) :=
  exists_logarithmicCutoff

example : Tendsto twoPointProfileEnergy (𝓝[>] (0 : ℝ)) (𝓝 0) :=
  twoPointCutoffEnergy_tendsto_zero

example {α : ℝ} (hα : 0 < α) :
    Tendsto (threePointCutoffEnergy α) (𝓝[>] (0 : ℝ)) (𝓝 0) :=
  threePointCutoffEnergy_tendsto_zero hα

example (θ : Configuration) (x : ℝ) :
    factorialMeasure θ 2 {pairTuple x x} =
      (θ.count {x} : ℝ≥0∞) * ((θ.count {x} - 1 : ℕ) : ℝ≥0∞) :=
  factorialMeasure_repeatedPair θ x

example (x : ℝ) :
    factorialMeasure (SineBetaDLR.Configuration.ofTuple ![x, x]) 2 {pairTuple x x} = 2 := by
  let θ := SineBetaDLR.Configuration.ofTuple ![x, x]
  have hMass : θ.measure {x} = 2 := by
    change (∑ i : Fin 2, Measure.dirac (![x, x] i)) {x} = 2
    rw [Measure.finsetSum_apply, Fin.sum_univ_two]
    simp [Measure.dirac_apply_of_mem (mem_singleton x), one_add_one_eq_two]
  have hCount : θ.count {x} = 2 := by
    unfold SineBetaDLR.Configuration.count
    rw [hMass]
    simp
  change factorialMeasure θ 2 {pairTuple x x} = 2
  rw [factorialMeasure_repeatedPair, hCount]
  norm_num

noncomputable example (k : ℕ) : ProbabilityTheory.Kernel Configuration (Tuple k) := factorialKernel k

example {μ : Law} {r : ℝ} {n : ℕ} {p : Density n}
    (hp : IsSectorDensity μ r n p) {F : Configuration × Configuration → ℝ≥0∞}
    (hF : Measurable F) :
    ∀ᵐ η ∂(exteriorLaw μ r),
      (∫⁻ ξ in insideSector r n, F (η, ξ) ∂(insideGivenOutside μ r η)) =
        (↑(n.factorial) : ℝ≥0∞)⁻¹ *
          (∫⁻ x, (p (η, x) : ℝ≥0∞) * F (η, SineBetaDLR.Configuration.ofTuple x)
            ∂(windowVolume r n)) :=
  hp.ae_lintegral hF

example : MeasurableSet (hits collision) := measurableSet_hits_collision

example (μ : Law) (A : Set Configuration) : (μ : Measure Configuration) A ≤ capacity μ A :=
  measure_le_capacity μ A

example {μ : Law} (hμ : Assumption11 μ) {m r : ℝ} (hr : 0 < r) (hmr : m < r)
    (hE : Tendsto (fun ε => preEnergy μ (criticalPairCutoff m r ε)) (𝓝[>] (0 : ℝ)) (𝓝 0)) :
    capacity μ (localizedCollision m) = 0 :=
  localizedCollision_capacity_zero_of_criticalPairEnergy hμ hr hmr hE

#print axioms exists_logarithmicCutoff
#print axioms twoPointCutoffEnergy_tendsto_zero
#print axioms threePointCutoffEnergy_tendsto_zero
#print axioms factorialMeasure_ofTuple
#print axioms factorialMeasure_repeatedPair
#print axioms factorialKernel
#print axioms pairCutoff_localSmooth
#print axioms pairCutoff_eq_one_at_collision
#print axioms l2DistanceSq_pairCutoff_le
#print axioms pairCutoff_l2_tendsto_zero
#print axioms orderedEnergyExpansion_embeddings
#print axioms fderiv_finitePairSum_single
#print axioms finitePairCutoff_energy_le
#print axioms abs_deriv_logarithmicPair_le_supportedProfile
#print axioms exists_criticalPairDerivative_bound
#print axioms continuous_criticalPairCutoff
#print axioms criticalPairCutoff_l2_tendsto_zero
#print axioms localizedCollision_capacity_zero_of_criticalPairEnergy
#print axioms capacity_le_four_of_continuous_core
#print axioms oneDimensional_weightedTraceLowerBound_graphLimit
#print axioms weightedStripEnergy_lowerBound
#print axioms exists_subseq_ae_two_inner_lintegrals_tendsto_zero
#print axioms lintegral_diagonalCoordinates
#print axioms hasDerivAt_diagonalSlice
#print axioms IsSectorDensity.ae_lintegral
#print axioms IsSectorDensity.ae_tuple_of_ae
#print axioms ae_eq_insideGivenOutside
#print axioms exists_compact_exterior_positive
#print axioms exists_compactCollisionWitness_tube
#print axioms capacity_eq_zero_of_cutoff_sequence
#print axioms closedEnergy_const
#print axioms measure_le_capacity
#print axioms measurableSet_hits_collision
#print axioms mixedHitProbability_collision_eq_lintegral
#print axioms pair_vandermonde_le_linear
#print axioms triple_vandermonde_le_diameter

example {μ : Law} (hμ : Assumption11 μ) {m : ℝ} :
    capacity μ (localizedCollision m) = 0 :=
  localizedCollision_capacity_zero hμ m

example {μ : Law} (hμ : Assumption11 μ) : capacity μ collision = 0 :=
  collision_capacity_eq_zero hμ

example {μ : Law} (hμ : Assumption13 μ) : 0 < capacity μ collision :=
  collision_capacity_pos_of_assumption13 hμ

example {μ : Law} {p : SectorDensities} (hp : SectorRegularity μ p) {r : ℝ} (hr : 0 < r) :
    Closable μ ∧ WindowClosable μ r :=
  ⟨closable_of_sectorRegularity hp, windowClosable_of_sectorRegularity hp hr⟩

example {μ : Law} {f : Configuration → ℝ} {e : ℝ≥0∞} (h : HasClosedEnergy μ f e)
    {r : ℝ} (hr : 0 < r) : ∃ e_r, e_r ≤ e ∧ HasClosedWindowEnergy μ r f e_r :=
  h.window hr

example {μ : Law} {β : ℝ} (hD : SineBetaDLR.CanonicalDLR β μ) (hI : SineBetaDLR.UnitIntensity μ)
    (hR : SineBetaDLR.NumberRigid μ) (hβ : β < 1) : Assumption13 μ :=
  assumption13_of_canonicalDLR hD hI hR hβ

example {μ : Law} (hcl : Closable μ) {f : Configuration → ℝ} {e : ℝ≥0∞}
    (he : HasClosedEnergy μ f e) : closedEnergy μ f = e :=
  closedEnergy_eq_of_hasClosedEnergy hcl he

#print axioms sum_sectorRep_fderiv_sq_eq_ofTuple_eq
#print axioms squareField_eq_windowSquare_of_local
#print axioms measurable_squareField
#print axioms preEnergy_parallelogram
#print axioms HasClosedEnergy.unique
#print axioms windowSquare_pairCutoff_le_factorial
#print axioms preEnergy_pairCutoff_le_correlations
#print axioms twoPointCorrelationEnergy_tendsto_zero
#print axioms threePointCorrelationEnergy_tendsto_zero
#print axioms criticalPairCutoff_preEnergy_tendsto_zero
#print axioms localizedCollision_capacity_zero
#print axioms collision_capacity_zero_of_countable_subadditivity
#print axioms lintegral_windowSquare_disintegrate
#print axioms preEnergy_eq_iSup_coreWindowEnergy
#print axioms closable_of_fixedWindowVanishing
#print axioms closable_of_labelledSectorVanishing
#print axioms map_sectorMeasure_le
#print axioms exists_sectorGraph_L2_limit
#print axioms map_pairRemainderEquiv_prod
#print axioms weightedPairMeasure_le_sector
#print axioms half_pairGraphEnergy_limit_le
#print axioms weightedDiagonal_square_lowerBound_of_fullGraphLimit
#print axioms exists_sectorPair_C1_extension_on_strip
#print axioms weightedPairGraph_lintegral_lowerBound
#print axioms collision_capacity_pos_of_assumption13
#print axioms assumption11_at_beta_one
#print axioms localCollisionLowerBound_of_separated_factor
#print axioms exists_positive_rigid_collision_sector
#print axioms isSectorDensity_factorial_of_canonical
#print axioms isSectorDensity_zero_of_canonical
#print axioms splitLaw_eq_closedWindow_of_unitIntensity
#print axioms windowVolume_eq_closedWindow
#print axioms ae_eq_insideGivenOutside_of_closedWindow
#print axioms assumption13_of_rigid_canonical_factors
#print axioms theorem12_of_capacity_and_association
#print axioms theorem14_of_closability_and_hitting
#print axioms theorem15_of_sine_inputs
#print axioms weightedPartial_eq_zero_of_graphLimit
#print axioms closable_of_sectorRegularity
#print axioms windowClosable_of_sectorRegularity
#print axioms HasClosedEnergy.window
#print axioms capacity_iUnion_eq_zero_of_nonnegative_core_tests
#print axioms collision_capacity_eq_zero
#print axioms factorialMeasure_dilate
#print axioms isCorrelation_of_dilate_map
#print axioms exteriorGibbsKernel_eq_dlrLabelledWeight
#print axioms nonempty_canonicalLabelledDensities
#print axioms closable_of_canonicalDLR
#print axioms assumption13_of_canonicalDLR
#print axioms theorem12_of_association_and_polarity
#print axioms theorem14_of_association_and_hitting
#print axioms theorem15_of_sine_form_assumptions_and_association
#print axioms exists_closedForm_variational_resolvent
#print axioms hasClosedEnergy_iff_closedEnergyHilbertGraph
#print axioms HasClosedEnergy.of_tendsto_of_bound
#print axioms closed_markov_unitClip
#print axioms isCompact_of_isClosed_of_uniform_local_count_bound
#print axioms exists_smooth_count_cutoff
#print axioms exists_countable_continuous_core_separating
#print axioms formDense_hasQuasiContinuousVersion
#print axioms exists_compact_nest_of_closable
#print axioms quasiRegular_of_closable
#print axioms coreL2Set_dense
#print axioms formResolvent_isPositive
#print axioms formResolvent_sub_apply
#print axioms formResolvent_injective
#print axioms toLp_eq_formResolvent_of_variational
#print axioms ae_normalized_formResolvent_mem_Icc
#print axioms energyBilinear_eq_zero_of_core_constant_on_open
#print axioms capacity_iUnion_eq_zero_countable
#print axioms formExceptional_iff_capacity_eq_zero
#print axioms QuasiContinuous.quasiEverywhere_eq_of_ae_eq
#print axioms exists_equilibriumPotential
#print axioms openCapacity_eq_integral_equilibriumPotential
#print axioms ProperlyAssociatedDiffusion.ae_mixed_path_forall_ne_cemetery
#print axioms ProperlyAssociatedDiffusion.quasiEverywhere_ae_path_forall_ne_cemetery
#print axioms eq_of_positive_laplace_moments
#print axioms integral_future_at_deterministic_time
#print axioms measurableSpace_path_eq_rationalCoordinates
#print axioms quasiEverywhere_forall_transitionStateMeasure_eq_of_same_form
#print axioms quasiEverywhere_pathLaw_eq_of_same_form
#print axioms collision_measure_eq_zero_of_sectorRegularity
#print axioms hitsByTime_closed_iff_forall_neighborhood
#print axioms mixedHitProbability_eq_zero_of_capacity_eq_zero_of_open_bounds
#print axioms mixedHitProbability_collision_pos_of_open_bounds
#print axioms theorem12_of_one_associated_diffusion
#print axioms theorem14_of_one_associated_diffusion
#print axioms equilibrium_minimizer_nonnegative_variation
#print axioms equilibrium_normalized_formResolvent_le
#print axioms openHittingBounds_of_equilibriumIdentity
#print axioms closedDomain_and_closedEnergy_eq_zero_of_fixed_transition
#print axioms ae_const_of_fixed_transition_of_irreducible
#print axioms mixedHitProbability_eq_positiveTime_of_measure_eq_zero
#print axioms quasiEverywhere_hitProbability_eq_positiveTime_of_capacity_eq_zero
#print axioms equilibrium_laplace_response_le
#print axioms normalizedResolventSequence_tendsto_apply
#print axioms measurable_hittingTime_of_isOpen
#print axioms mixedDiscountedHitMass_eq_lintegral_discountedHittingTime
#print axioms quasiEverywhere_hitProbability_eq_zero_of_mixed_of_future_identity
#print axioms integral_weighted_future_at_deterministic_time
#print axioms integral_shifted_pathProduct_eq
#print axioms quasiEverywhere_pathShift_law_eq_restart
#print axioms futureHitMarkovIdentity_of_closable
#print axioms quasiEverywhere_collision_polar_of_open_equilibrium
#print axioms ae_transition_hitProbability_toReal_eq
#print axioms theorem12_of_association_and_open_equilibrium
#print axioms theorem14_of_association_open_equilibrium_and_recurrence
#print axioms yosidaSemigroup_add
#print axioms yosidaSemigroup_eq_scaled_exp
#print axioms norm_yosidaSemigroup_apply_le
#print axioms ae_yosidaSemigroup_mem_Icc
#print axioms norm_yosidaSemigroup_sub_le
#print axioms tendstoUniformlyOn_yosidaSemigroup_apply
#print axioms formSemigroup_add
#print axioms formSemigroup_constant
#print axioms formSemigroup_isSymmetric
#print axioms ae_formSemigroup_mem_Icc
#print axioms integral_discounted_formSemigroup_eq_formResolvent
#print axioms formSemigroup_graph_energy_le
#print axioms isNest_of_unit_form_tests
#print axioms quasiEverywhere_conditional_pathShift_law_eq_restart
#print axioms quasiEverywhere_collision_hitProbability_eq_one_of_irreducible
#print axioms theorem14_of_association_and_open_equilibrium
#print axioms energyBilinear_eq_zero_of_closed_constant_on_open
#print axioms exists_borel_quasiContinuous_version
#print axioms capacity_abs_superlevel_le
#print axioms exists_strictMono_quasiEverywhere_tendsto_of_formNormSq_tendsto_zero
#print axioms openPenalty_mass_eq_mixed_openSoftHit
#print axioms openEquilibriumIdentity_of_properAssociation
#print axioms theorem12_of_proper_association
#print axioms theorem14_of_proper_association
#print axioms exists_rational_configuration_projectiveKernel
#print axioms ae_integral_formTransitionKernel_eq
#print axioms quasiEverywhere_isRatStieltjesPoint_properTransitionCDF
#print axioms quasiContinuous_properFormTransitionKernel_apply
#print axioms rationalMarkovKernel_map_finite
#print axioms rationalMarkovKernel_starts
#print axioms rational_maximal_of_setIntegral_le
#print axioms quasiContinuous_integral_properFormTransitionKernel
#print axioms quasiEverywhere_properFormTransitionKernel_add
#print axioms quasiEverywhere_properFormTransitionKernel_apply_null
#print axioms exists_rational_formTransitionSemigroup
#print axioms exists_rational_form_skeleton

example (μ : Law) (hcl : Closable μ) : Nonempty (ProperlyAssociatedDiffusion μ) :=
  exists_properlyAssociatedDiffusion_of_closable hcl

example (μ : Law) (hA : Assumption11 μ) (hQR : QuasiRegular μ) (X : ProperlyAssociatedDiffusion μ) :
    capacity μ collision = 0 ∧ QuasiEverywhere μ (fun θ => hitProbability X collision θ = 0) :=
  ⟨(theorem12 μ hA).1, ((theorem12 μ hA).2 hQR).2 X⟩

example (μ : Law) (hA : Assumption13 μ) (hQR : QuasiRegular μ)
    (X : ProperlyAssociatedDiffusion μ) (hIrr : Irreducible μ) :
    Closable μ ∧ 0 < capacity μ collision ∧ 0 < mixedHitProbability X collision ∧
      QuasiEverywhere μ (fun θ => hitProbability X collision θ = 1) := by
  obtain ⟨hc, hcap, hhit⟩ := theorem14 μ hA
  exact ⟨hc, hcap, ((hhit hQR).2 X).1, ((hhit hQR).2 X).2 hIrr⟩

#print axioms exists_rationalSkeleton_good_continuous
#print axioms exists_continuous_form_path_of_closable
#print axioms strongMarkovAt_of_rational_deterministicMarkov
#print axioms exists_properlyAssociatedDiffusion_of_closable
#print axioms theorem12
#print axioms theorem14

example {μ : Law} (hcl : Closable μ) (X : ProperlyAssociatedDiffusion μ) :
    ∃ N : Set Configuration, MeasurableSet N ∧ capacity μ N = 0 ∧
      ∀ θ ∉ N, StartsAt X.laws θ ∧ StrongMarkovAt X.laws θ ∧
        (∀ᵐ path ∂X.laws θ, ∀ t : Time, path.val t ≠ cemetery) ∧
        (∀ᵐ path ∂X.laws θ, ∀ t : Time, path.val t ∉ Sum.inl '' N) :=
  exists_measurable_allTime_good_exceptional_set hcl X

#print axioms exists_measurable_allTime_good_exceptional_set
#print axioms semigroupQuadraticLimit_iff_closedEnergyHilbertGraph
