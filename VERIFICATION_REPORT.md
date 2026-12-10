# Verification report

## Source checks

The preparation checks cover the packaged mathematical sources, their local import closure, exact public dependency pins, file hashes, theorem signature contracts, documentation links, and the four designated comparator placeholders. Lexical comparison with the source baseline preserves executable Lean tokens through comment cleanup, including definitions, statements, proofs and imports. The source comparison covered 1,607 copied modules with zero executable-token differences. The snapshot ledger records 1,612 Lean source hashes, including the four comparator files and the combined verification check. Configuration was adapted to vendor paths and the comparator entry points were relocated.

A fresh-checkout compilation of the packaged source completed on 10 December 2026. The commands, tested revision and cache scope are recorded below. The comparator and independent-kernel evidence remains historical.

## Clean compilation, 10 December 2026

The tested source commit is `9952f08bb06435512ae68b562202d17ba5e4925c`, tree `90976fa179a1eb61f551561b0c12eeca5dfc5ec4`. The checkout was cloned from the release repository with no release or vendored build outputs. Lean `v4.36.0-rc1`, compiler `c9afcddf514a6772bd4d649f7cfc04eff0b9f15e`, ran on Linux 6.18.64 x86_64 with `LEAN_NUM_THREADS=2`. All nine public dependency revisions match the lockfile.

| Command | Result |
| --- | --- |
| `lake --no-ansi build` | Passed, 8,333 jobs |
| `lake --no-ansi build verification.Check` | Passed, 11,609 jobs |
| `lake env lean -DautoImplicit=false verification/Check.lean` | Passed |
| `python3 -B verification/check.py --axiom-log <axioms-log>` | Passed |

The main-result applications compiled, and their transitive axiom reports contain only `propext`, `Classical.choice` and `Quot.sound`. Every retained Lean source and the comparator configurations agree with the recorded source contracts. Compilation checks the supplied statements and proofs. Source correspondence and the previously documented limitations retain the scope in [CORRESPONDENCE.md](CORRESPONDENCE.md).

The initial lockfile was rejected before compilation because its five hyphenated local package names used unquoted JSON name strings. Their serialization was corrected to the quoted spelling required by the pinned Lake parser. This preserved the resolved names, paths, dependency revisions and mathematical source. The first cache command failed because its default directory was read-only. A writable-cache attempt encountered repeated proxy HTTP 403 failures and was stopped with exit 143. The build then used isolated existing caches of the exact pinned public dependencies. Those cache directories contained no release or companion module roots. All release and companion proof inputs were compiled freshly from source bundled in the checkout.

[Ordinary build](verification/evidence/clean-build-2026-12-10.log) · [Combined interface build](verification/evidence/interface-build-2026-12-10.log) · [Main axioms](verification/evidence/axioms-2026-12-10.log) · [Source and axiom policy](verification/evidence/source-check-2026-12-10.log) · [Compilation record and log hashes](verification/evidence/compilation-2026-12-10.json)

The new compilation logs omit checkout absolute-path prefixes and ANSI color escapes; diagnostics and outcomes are retained. The report and supporting evidence were added after testing. These changes affect documentation and inventory records. No new comparator, independent checker, proof export or standalone kernel replay was run.

## Historical mathematical checks

The original ordinary build passed 8,333 jobs. Compiled inspection covered 230 production modules and found zero proof holes. Theorem 1.2 and Theorem 1.4 passed Comparator statement agreement, axiom filtering and all six kernels in a single run. Theorem 1.5 and the later tail upgrade passed statement agreement, axiom filtering and Lean's default kernel in a dedicated pass. Five additional kernels accepted the same solution export in the bundled pass. That bundled container was deliberately stopped during its duplicate default-kernel replay and has exit status 137.

The accepted additional checkers were Lean paranoid, lean4lean, nanoda, con-leche and con-ron. For the core suite lean4lean checked 59,051 declarations and con-leche/con-ron accepted 59,050 records. For the Sineβ suite those counts were 98,438 and 98,437. Both verified checkers reported one internally modelled Lean.Syntax inductive block with 30 generated records. The default checker and all imported axiom reports permitted only `propext`, `Classical.choice` and `Quot.sound`.

[Core comparator](verification/evidence/core-comparator.log) · [Sineβ default comparator](verification/evidence/sine-default-comparator.log) · [Sineβ additional kernels](verification/evidence/sine-bundled-kernels.log) · [Core build](verification/evidence/core-build.log) · [Sineβ build](verification/evidence/sine-build.log)

## Binding and limitations

The [source binding](verification/evidence/source-binding.json) records lexical identity to the checked mathematical sources. This includes the existing Orbital Beta two-file elaboration port. The [source ledger](verification/lean-sources.json), [statement ledger](verification/statements.json) and [external dependency manifest](verification/source.json) identify the packaged content. Relocation preserves module names. The compilation above validates the local source packaging and dependency configuration. The relocated comparator launcher has not been rerun on this package; its export and independent-kernel evidence remains the historical record described here.

Evidence copies remove container project prefixes and replace local absolute paths. Mathematical diagnostics, kernel qualifications and exit statuses are preserved. The [archival hash record](verification/evidence/archival-hashes.json) contains the original and public-copy hashes. The [Sineβ export hashes](verification/evidence/sine-export-sha256.txt) bind the successful default pass to the five additional kernel acceptances. Export files are not included.

Earlier unsuccessful runs are retained as qualified evidence. The [initial sandbox failure](verification/evidence/initial-sandbox-failure.log) reached the kernel stage but failed to create a mount point. The [initial Sineβ import failure](verification/evidence/initial-sine-import-failure.log) stopped before comparison on a missing extended DLR object. The [adapter elaboration failure](verification/evidence/sine-adapter-elaboration-failure.log) stopped before comparison on an extra proof argument. Each subsequent successful check used the corrected launcher or formulation adapter. None of these unsuccessful runs is counted as an acceptance.
