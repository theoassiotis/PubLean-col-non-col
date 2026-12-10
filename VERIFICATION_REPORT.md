# Verification report

## Source checks

The preparation checks cover the packaged mathematical sources, their local import closure, exact public dependency pins, file hashes, theorem signature contracts, documentation links, and the four designated comparator placeholders. Lexical comparison with the source baseline preserves executable Lean tokens through comment cleanup, including definitions, statements, proofs and imports. The source comparison covered 1,607 copied modules with zero executable-token differences. The snapshot ledger records 1,612 Lean source hashes, including the four comparator files and the combined verification check. Configuration was adapted to vendor paths and the comparator entry points were relocated.

No clean build, new proof export, comparator invocation or kernel replay of this packaged snapshot has been run. The scripts are supplied for those checks. The previous successful build and kernel evidence applies to the source baseline described below.

## Historical mathematical checks

The original ordinary build passed 8,333 jobs. Compiled inspection covered 230 production modules and found zero proof holes. Theorem 1.2 and Theorem 1.4 passed Comparator statement agreement, axiom filtering and all six kernels in a single run. Theorem 1.5 and the later tail upgrade passed statement agreement, axiom filtering and Lean's default kernel in a dedicated pass. Five additional kernels accepted the same solution export in the bundled pass. That bundled container was deliberately stopped during its duplicate default-kernel replay and has exit status 137.

The accepted additional checkers were Lean paranoid, lean4lean, nanoda, con-leche and con-ron. For the core suite lean4lean checked 59,051 declarations and con-leche/con-ron accepted 59,050 records. For the Sineβ suite those counts were 98,438 and 98,437. Both verified checkers reported one internally modelled Lean.Syntax inductive block with 30 generated records. The default checker and all imported axiom reports permitted only `propext`, `Classical.choice` and `Quot.sound`.

[Core comparator](verification/evidence/core-comparator.log) · [Sineβ default comparator](verification/evidence/sine-default-comparator.log) · [Sineβ additional kernels](verification/evidence/sine-bundled-kernels.log) · [Core build](verification/evidence/core-build.log) · [Sineβ build](verification/evidence/sine-build.log)

## Binding and limitations

The [source binding](verification/evidence/source-binding.json) records lexical identity to the checked mathematical sources. This includes the existing Orbital Beta two-file elaboration port. The [source ledger](verification/lean-sources.json), [statement ledger](verification/statements.json) and [external dependency manifest](verification/source.json) identify the packaged content. Relocation preserves module names. Local source packaging and rewritten configuration still require a clean build of this exact snapshot before an end-to-end packaged verification verdict can be claimed.

Evidence copies remove container project prefixes and replace local absolute paths. Mathematical diagnostics, kernel qualifications and exit statuses are preserved. The [archival hash record](verification/evidence/archival-hashes.json) contains the original and public-copy hashes. The [Sineβ export hashes](verification/evidence/sine-export-sha256.txt) bind the successful default pass to the five additional kernel acceptances. Export files are not included.

Earlier unsuccessful runs are retained as qualified evidence. The [initial sandbox failure](verification/evidence/initial-sandbox-failure.log) reached the kernel stage but failed to create a mount point. The [initial Sineβ import failure](verification/evidence/initial-sine-import-failure.log) stopped before comparison on a missing extended DLR object. The [adapter elaboration failure](verification/evidence/sine-adapter-elaboration-failure.log) stopped before comparison on an extra proof argument. Each subsequent successful check used the corrected launcher or formulation adapter. None of these unsuccessful runs is counted as an acceptance.
