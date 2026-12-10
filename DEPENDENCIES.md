# Dependencies

Lean is pinned to `v4.36.0-rc1`, compiler `c9afcddf514a6772bd4d649f7cfc04eff0b9f15e`. Mathlib is pinned to `625d8914199bc567cca9b91f90e8e5afafa5ae51`. The complete external pins are in [lake-manifest.json](lake-manifest.json). All external Git dependencies are public Lean infrastructure.

The source import closure is bundled under `vendor/`. Package names, namespaces and module paths are preserved. The root retains TOML configuration and loads the companions through local paths. Each companion exposes its imported library modules without remote requirements. The resolved root lock supplies the same external versions to all packages. The Orbital Beta sources include the existing two-file Lean 4.36 elaboration port in `Foundations/FiniteTail.lean` and `Foundations/WeightedRoots.lean`.

| Directory | Mathematical input |
| --- | --- |
| SineBetaDLR | Counting configurations, circular-limit law, canonical conditional densities, rigidity and intensity |
| SineBetaMom | Correlation formula, phase construction and factorial local limits |
| SineBetaTailTriviality | Correlation transfer, checked tail triviality and sector irreducibility |
| OrbitalBeta | Hua–Pickrell law and compatible OV and random-entire modules |
| CBetaE | Circular ensemble moments |
| LaguerrePilot | Imported Laguerre identities |

All required companion mathematical inputs are included as source. [Licences](THIRD_PARTY_NOTICES.md)

The JSON lockfile uses Lean's quoted name spelling for package names containing hyphens. In environments with a read-only home directory, set `MATHLIB_CACHE_DIR` to a writable directory as in the README. The public cache endpoint may be restricted by network policy. The clean compilation described in [VERIFICATION_REPORT.md](VERIFICATION_REPORT.md) used isolated cached artifacts of the exact pinned public dependencies and rebuilt all release and companion inputs from bundled source.
