# Paper-to-Lean correspondence

The source is [arXiv:2607.22333v1](https://arxiv.org/abs/2607.22333v1),
dated 24 July 2026. Page numbers refer to that version. The principal types
are in [Statements.lean](CollisionNoncollision/Statements.lean).

| Paper result | Lean declaration | Actual scope |
| --- | --- | --- |
| Assumption 1.1, p. 6, (1.5)–(1.8) | `CollisionNoncollision.Assumption11` | Closability, the full second and third factorial identities, symmetry and local integrability, and one common local bound constant with a positive triple exponent per interval. |
| Theorem 1.2, p. 6 | `CollisionNoncollision.theorem12` | Zero collision capacity. Under quasi-regularity, an associated diffusion exists and every properly associated version has zero hitting probability capacity-q.e. |
| Assumption 1.3, p. 7, (1.9) | `CollisionNoncollision.IsSectorDensity`, `SectorRegularity`, `LocalCollisionLowerBound`, `Assumption13` | Regularity in every positive window and every sector. A positive exterior-measure set and compact positive-volume remainder support a local lower bound with `0 ≤ β < 1`, including β = 0 and the empty remainder. |
| Theorem 1.4, p. 7 | `CollisionNoncollision.theorem14` | Closability and positive collision capacity follow from Assumption 1.3. Under quasi-regularity, every associated version has positive stationary mixed hitting probability. Irreducibility gives probability-one hitting capacity-q.e. |
| Theorem 1.5, pp. 7–8 | `CollisionNoncollision.theorem15` | Every β > 0 and the unit-intensity circular weak-limit law. Closability, quasi-regularity and diffusion existence are proved. Zero capacity and capacity-q.e. avoidance are each equivalent to β ≥ 1. Below one, capacity and stationary mixed hitting probability are positive. |
| Remark 1.6, p. 8 | `CollisionNoncollision.sineBeta_subcritical_hit_one_of_irreducible`, `sineBeta_collision_qe_dichotomy_of_checked_tail` | The irreducible implication and the stronger unconditional conclusion using the included later tail-triviality theorem. This is distinct from the July statement that tail triviality was open. |
| Lemma 2.1, pp. 8–9, (2.1)–(2.2) | `CollisionNoncollision.exists_logarithmicCutoff` | The exact even smooth cutoff, closed plateau, strict closed-support inclusion and uniform derivative constant for `0 < ε < 1/4`. |
| Lemma 2.2, pp. 9–10, (2.3)–(2.5) | `CollisionNoncollision.pairCutoff_localSmooth`, `pairCutoff_eq_one_at_collision`, `continuous_criticalPairCutoff` | Local smoothness, vague continuity and the unit plateau on local collisions, including repeated positions. |
| Proposition 2.3, pp. 10–12 | `CollisionNoncollision.localizedCollision_capacity_zero` | Centered windows. Containment in a centered window and `capacity_mono` give the arbitrary bounded-interval conclusion. |
| (2.6)–(2.15), pp. 10–13 | `CollisionNoncollision.criticalPairCutoff_l2_tendsto_zero`, `twoPointCorrelationEnergy_tendsto_zero`, `threePointCorrelationEnergy_tendsto_zero`, `criticalPairCutoff_preEnergy_tendsto_zero`, `collision_capacity_eq_zero` | The mass and energy limits along the full right-hand filter ε ↓ 0, the two- and three-point estimates, and global zero capacity by summable cutoffs. |
| Lemma 3.1, pp. 13–14 | `CollisionNoncollision.closable_of_sectorRegularity`, `windowClosable_of_sectorRegularity`, `HasClosedEnergy.window`, `HasClosedWindowEnergy.unique` | Closability on the common core for the global and every positive-window form, with closed-domain inclusion and energy domination. |
| Lemma 3.2, pp. 14–16, (3.2) | `CollisionNoncollision.oneDimensional_weightedTraceLowerBound_graphLimit`, `weightedDiagonal_square_lowerBound_of_fullGraphLimit` | Partial as a standalone source-form lemma. The scalar estimate and diagonal bound are proved for explicit weighted graph limits and strip admissibility. A separately packaged full-square `H¹_w(J²)` completion is absent. |
| §3 Claim, pp. 17–18, (3.5)–(3.6) | `CollisionNoncollision.exists_sectorGraph_L2_limit`, `weightedPairGraph_lintegral_lowerBound` | Joint full-sequence L² limits and one common a.e. fibre subsequence. Smooth representatives and graph estimates on the strip suffice for the collision proof. Full-square fibre Sobolev membership and the separate `L²(K;H¹_w(J²))` assertion are partial. |
| (3.3)–(3.8), pp. 16–19 | `CollisionNoncollision.exists_compactCollisionWitness_tube`, `collision_capacity_pos_of_assumption13` | Compact collision witness, uniform tube, disintegration, and a positive lower bound uniform over admissible tests and open neighborhoods. The global positive-capacity theorem is exported. |
| §4, Sineβ application, pp. 20–22 | `CollisionNoncollision.closable_of_canonicalDLR`, `assumption13_of_canonicalDLR`, `exists_sineBeta_unit_correlation_family`, `sineBeta_assumption11`, `quasiRegular_of_closable` | The actual circular-limit law supplies unit intensity, rigidity, canonical conditional densities and the factorial correlations. The critical endpoint is included. Quasi-regularity uses a direct compact-nest construction. |
| Proposition 4.1, pp. 22–23 | No declaration | The determinantal application with a jointly locally Lipschitz kernel and closable pre-form is omitted. |

The theorem names in the table are in the `CollisionNoncollision` namespace.
The Sineβ correlation and final theorem proofs are in
[the factorial bridge](verification/TailFactorialKernelBridge.lean), and the
later tail conclusion is in [the hitting bridge](verification/TailCollisionHandoff.lean).

## Objects and normalization

`Configuration` is the locally finite counting-measure carrier with the vague
Borel structure. Multiplicities are allowed. `Particle θ` assigns a distinct
index below each point's multiplicity. `factorialMeasure` sums ordered
injective particle-index tuples, so two different indices at one position
contribute to the factorial measure on a coordinate diagonal.

The conditional measure is the regular conditional kernel of the joint
exterior/interior split law. `IsSectorDensity` represents its full n-particle
sector mass by a tuple pushforward weighted by exactly `1/n!`. It is not
renormalized within that sector. For n = 0 the tuple space is a singleton of
volume one. The Sineβ density construction multiplies the occupied labelled
probability density by n! once.

The square field contains the factor 1/2. The capacity is the outer
1-capacity of the actual graph closure, with a.e. admissibility on vague-open
supersets. `QuasiEverywhere` means outside a set of this capacity zero.
`ProperlyAssociatedDiffusion` is the canonical path-law interface with
right-continuous paths, continuity before the lifetime, a cemetery state,
strong Markov identities, the exact variational resolvent and positive-time
quasi-continuity. Version comparisons identify full path laws capacity-q.e.
The hitting event includes time zero. The assumptions imply zero initial-law
collision mass, which identifies the mixed claim with the positive-time
convention. The irreducible argument obtains a hit at or after time one.

`SineBetaDLR.IsSineBeta` identifies the law by the full circular-ensemble weak
limit in vague topology after unfolding by `N/(2π)`. Existence and uniqueness
are proved for each β > 0. The correlation transfer uses density
`(2π)^n ρraw(2πx)` in unit scale. Theorem 1.5 has no extra correlation, DLR,
association or recurrence premise.

## Proof routes and limits

The noncollision proof follows the logarithmic cutoff, pair statistic, mass
bound, derivative expansion and two- and three-point estimates of §2. The
collision proof follows the weighted trace, midpoint coordinates, compact
witness, conditional disintegration and density lower bound of §3.
[CORRECTIONS.md](CORRECTIONS.md) records alternative constructions for the
Dirichlet-form background and the precise differences in Sobolev interfaces.

The comparator endpoints are the three principal theorems and the later
probability-one upgrade. Their challenges import the audited statement
interface and its definition dependencies. Matching solutions consume the
actual proved exports. The principal statements have only the mathematical
hypotheses shown above.

The complete exterior direct-integral domain converse, numerical capacity
subadditivity for arbitrary sets, the unbounded self-adjoint-generator
formulation, Osada's original sufficient criterion with a separate Janossy
comparison, and the general recurrence characterization are outside the
standalone interfaces. Their uses in the principal proofs are discharged by
specialized checked arguments. The labelled Dyson equations (1.1), (1.4),
the cited SDE identifications and strong-solution results, and prospective
Airy/Bessel applications are omitted. The paper has no appendix.
