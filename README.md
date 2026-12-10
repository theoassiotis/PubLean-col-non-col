# Collision and non-collision for diffusions on configuration space

A Lean formalisation of Theorems 1.2, 1.4 and 1.5 of
[Collision and non-collision for diffusions on configuration space,
arXiv:2607.22333v1](https://arxiv.org/abs/2607.22333v1), dated 24 July 2026.

The configuration space consists of locally finite counting measures on the
real line and allows repeated positions. The noncollision criterion proves
zero collision capacity from local second- and third-factorial correlation
bounds. The collision criterion proves positive capacity from a conditional
sector-density lower bound with exponent below one. The associated diffusion
conclusions use the same capacity and hold for every properly associated
version, with the stated quasi-everywhere qualifications.

For the unit-intensity Sineβ law, β > 0, collision capacity is zero exactly
when β ≥ 1. Below one, collision has positive probability from the stationary
law. The included tail-triviality input also gives probability-one collision
capacity-quasi-everywhere below one, as in the later
[tail-triviality result](https://arxiv.org/abs/2610.10849v1).

The main declarations are `CollisionNoncollision.theorem12`,
`CollisionNoncollision.theorem14` and `CollisionNoncollision.theorem15`.
The first two are in `CollisionNoncollision/MainTheorems.lean` and the Sineβ
proof is in `verification/TailFactorialKernelBridge.lean`.
`CollisionNoncollision.sineBeta_collision_qe_dichotomy_of_checked_tail`
is the probability-one upgrade in `verification/TailCollisionHandoff.lean`.

[CORRESPONDENCE.md](CORRESPONDENCE.md) maps the paper to the precise Lean
statements and identifies partial and omitted results.
[CORRECTIONS.md](CORRECTIONS.md) records mathematical corrections,
representational conventions and alternative proofs.

## Build

Install [Lean using elan](https://github.com/leanprover/elan).
`lean-toolchain` selects Lean 4.36.0-rc1, and `lake-manifest.json` fixes the
public dependency revisions. Companion source is included under `vendor/`.
See [DEPENDENCIES.md](DEPENDENCIES.md).

```sh
MATHLIB_CACHE_DIR="$PWD/.lake/mathlib-cache" lake exe cache get
lake build
```

## Verify

```sh
bash scripts/verify.sh
bash scripts/verify-comparator.sh core
bash scripts/verify-comparator.sh sine
```

The comparator challenges cover the three main theorems and the later
probability-one upgrade. Their four intentional proof placeholders are
isolated from the mathematical library and discharged by the matching
solutions. [VERIFICATION.md](VERIFICATION.md) describes the commands and
platform requirements. [VERIFICATION_REPORT.md](VERIFICATION_REPORT.md)
records the source-preservation checks and the scope of the existing
comparator, axiom and kernel evidence.

## Licence

This project is licensed under the [Apache License 2.0](LICENSE).
Bundled source retains applicable licences and notices in
[THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

[Citation](CITATION.cff) · [Mathematical references](REFERENCES.md)
