# Verification

The public source inventory and contracts can be checked without invoking Lean.

```bash
python3 verification/check.py
```

Build the exact pinned package and check the main theorem applications and transitive axioms.

```bash
bash scripts/verify.sh
```

Run the core or Sineβ comparator suite on Linux with Docker, jq, Git, the pinned Lean toolchain and Bubblewrap. The pinned Debian image must be available to Docker. The launcher enables unprivileged namespaces inside an offline read-only container so the built-in Bubblewrap sandbox can run. The scripts preserve the export-based arrangement and use the built-in `lake comparator`.

```bash
bash scripts/verify-comparator.sh core
bash scripts/verify-comparator.sh sine
```

These commands build the relevant source, export the designated challenge and solution, compare their complete statement dependencies, filter permitted axioms, and invoke the default and five bundled kernels. The only permitted axioms are `propext`, `Classical.choice` and `Quot.sound`. Intentional placeholders occur only in comparator challenges.

The ordinary default build target is `CollisionNoncollision`. `verification.Check` and the Sineβ suite additionally consume the bundled companion bridges. The source inventory includes every copied production module, the full required companion import closure, and the checks. [Completed evidence and limitations](VERIFICATION_REPORT.md)
