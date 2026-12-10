# Corrections and differences from the paper

This document concerns [arXiv:2607.22333v1](https://arxiv.org/abs/2607.22333v1),
dated 24 July 2026, and the correlation input identified below. The numbered
main statements are retained on their stated parameter ranges.
[CORRESPONDENCE.md](CORRESPONDENCE.md) gives the complete advertised scope.

| ID | Source location | Kind and difference |
| --- | --- | --- |
| C1 | Lemma 3.2, pp. 14–15, around (3.2) | Printed inverse-weight notation on a signed interval |
| C2 | Lemma 3.2 proof, p. 14 | Order of choices for the uniform lower constant |
| C3 | Introduction p. 3 and Theorem 1.5 p. 8 | Parameter-range qualification |
| C4 | §1.1 p. 5, §2 p. 13, §3 p. 19, §4 p. 22 | Alternative Dirichlet-form proofs |
| C5 | Lemma 3.2 and §3 Claim, pp. 14–18 | Scope of the weighted Sobolev interfaces |
| C6 | Assiotis–Najnudel, arXiv:2602.08739v1, §1.1, (12), Lemma 2.13 and Theorem 1.8 | Correlation normalization correction |
| C7 | Remark 1.6, p. 8 | Later tail-triviality input |

## C1. Inverse of the absolute-value weight

The scalar argument writes the inverse of `|t|^β` as `t^(−β)` in a
displayed integral across a signed interval. The intended inverse weight is
`|t|^(−β)`, whose local integrability holds for β < 1.
The checked one-sided trace argument integrates the inverse weight only
at positive arguments. Its derivative is identified through graph convergence
and the fundamental theorem of calculus.

`CollisionNoncollision.oneDimensional_weightedTraceLowerBound_graphLimit`
in [WeightedTrace.lean](CollisionNoncollision/WeightedTrace.lean) proves the
lower bound for `0 ≤ β < 1`. The resulting diagonal and positive-capacity
arguments retain the principal statements.

## C2. Fix the strip radius before the admissible width

The proof begins by decreasing the strip radius R after referring to an
admissibility neighborhood. Read literally, this order can leave the lower
constant dependent on that neighborhood.

Choose R > 0 from the distance between the fixed compact interval L and the
complement of J. Then choose the smaller admissibility width from the open
neighborhood W by compactness. The trace constant depends on β and R,
while the lower bound is independent of the smaller width.

The implementation follows this order in
[PositiveCollisionCapacity.lean](CollisionNoncollision/PositiveCollisionCapacity.lean)
and [CollisionTube.lean](CollisionNoncollision/CollisionTube.lean).
It yields one positive lower bound for every admissible test and every open
neighborhood used in the capacity infimum. Theorem 1.4 has the printed scope.

## C3. Positive β for the Sineβ law

The introduction describes a subcritical range including β = 0.
The numbered Sineβ theorem and its §4 proof use β > 0.
The formalisation follows that numbered statement. Assumption 1.3 and the
weighted trace estimates separately allow exponent zero.

The range is explicit in `CollisionNoncollision.Theorem15` in
[Statements.lean](CollisionNoncollision/Statements.lean).
The endpoint β = 1 belongs to the zero-capacity branch. No Sineβ claim at
β = 0 is included.

## C4. Alternative proofs of the Dirichlet-form inputs

The paper invokes general quasi-regularity, diffusion-association, capacity
and recurrence theory. The included implementation proves the specialized
inputs for this exact configuration form.

`CollisionNoncollision.quasiRegular_of_closable` constructs compact nests
and a separating core directly, replacing the application of Osada's
sufficient criterion through bounded marginal Janossy densities.
`exists_properlyAssociatedDiffusion_of_closable` constructs the process from
the exact semigroup through rational observations and continuous paths.
`openEquilibriumIdentity_of_properAssociation` identifies open capacity by
soft penalties and discounted hitting. The irreducible probability-one
conclusion uses a zero-energy hitting observable and positive-time restart.

The corresponding implementations are in
[QuasiRegularity.lean](CollisionNoncollision/QuasiRegularity.lean),
[ProperAssociation.lean](CollisionNoncollision/ProperAssociation.lean),
[OpenPenaltyMassRepresentation.lean](CollisionNoncollision/OpenPenaltyMassRepresentation.lean)
and [RecurrentHit.lean](CollisionNoncollision/RecurrentHit.lean).
These are alternative proof routes for the same closure, capacity and
quasi-everywhere process conclusions.

## C5. Local graph estimates and full-square Sobolev statements

The source states Lemma 3.2 on the full-square weighted Sobolev space and
the subsequent Claim in a full-square mixed Sobolev space. The included
proof establishes the weighted graph estimates needed on a diagonal strip.
It supplies full-sequence joint L² convergence, one common a.e. fibre
subsequence, strip smooth approximants and weighted admissibility.

`CollisionNoncollision.weightedDiagonal_square_lowerBound_of_fullGraphLimit`
and `weightedPairGraph_lintegral_lowerBound` provide the estimates consumed
by `collision_capacity_pos_of_assumption13`. The independent full-square
completion interface and the separate full-square Claim are partial.
Theorem 1.4 is proved through the explicit graph data obtained from the
actual closed form. This scope qualification does not add a premise to it.

See [WeightedDiagonal.lean](CollisionNoncollision/WeightedDiagonal.lean),
[PairGraphSlices.lean](CollisionNoncollision/PairGraphSlices.lean) and
[SectorLimits.lean](CollisionNoncollision/SectorLimits.lean).

## C6. Dyson normalization in the correlation input

In [Assiotis–Najnudel, arXiv:2602.08739v1](https://arxiv.org/abs/2602.08739v1),
the circular Dyson normalizer requires denominator `Γ(1+β/2)^N`.
For the raw order-m correlation formula, the correction multiplies the
printed prefactor by `Γ(1+β/2)^m`. It applies to equation (12), Lemma 2.13
and Theorem 1.8. In particular, the raw first intensity is `1/(2π)`.

The included correlation theorem uses
`SineBetaMom.correlationConstantDysonProposal` in
[vendor/SineBetaMom/SineBetaMom/Constants.lean](vendor/SineBetaMom/SineBetaMom/Constants.lean).
The receiving [factorial bridge](verification/TailFactorialKernelBridge.lean)
uses the full ordered factorial identity and the exact change to unit scale.
The July collision criteria require local bounds without fixing their
numerical constants. Their statements are retained.

## C7. Tail triviality after the July paper

Remark 1.6 says tail triviality beyond β = 2 is open and explains that it
would imply irreducibility and subcritical probability-one collision.
The included [later result, arXiv:2610.10849v1](https://arxiv.org/abs/2610.10849v1)
supplies tail triviality for every positive β.

`CollisionNoncollision.sineBeta_receiving_irreducible_of_checked_tail`
identifies irreducibility for the receiving closed form, and
`sineBeta_collision_qe_dichotomy_of_checked_tail` proves the strengthened
hitting conclusion for every properly associated version. These are in
[TailCollisionHandoff.lean](verification/TailCollisionHandoff.lean).
Theorem 1.5 itself retains the July positive mixed-probability conclusion.
