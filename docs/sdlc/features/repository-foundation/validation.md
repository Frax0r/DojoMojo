# Validation - Repository Foundation

## Metadata

- **Feature:** `repository-foundation`
- **Validated:** 2026-08-15
- **Disposition:** PASS
- **Branch:** `feature/repository-foundation`
- **Checkpoint HEAD:** `211c2404980d3042ca4935ec5442d6f649d8411b`
- **Scope:** final unstaged Phase 3-6 implementation and evidence

## Final clean-state command

Only these ignored generated directories were resolved beneath the repository
root and removed before the final run: Game `.godot`, Core `bin`/`obj`, and
Core.Tests `bin`/`obj`. The exact handoff tree was then verified from a new
PowerShell child process:

```powershell
$env:GODOT4 = 'C:\Users\edmun\Desktop\GoDot\Godot_v4.7.1-stable_mono_win64_console.exe'
powershell.exe -NoProfile -File .\scripts\verify.ps1
```

Result: **PASS**, exit code 0. Restore recreated all three project outputs;
build completed with 0 warnings and 0 errors; 12/12 tests passed; architecture
and decision checks passed; Godot built the managed project and the headless
scene emitted `DOJO_FOUNDATION_SMOKE_OK`.

## Toolchain evidence

| Item | Verified value |
| --- | --- |
| Godot | `4.7.1.stable.mono.official.a13da4feb` |
| Installed Godot console executable SHA-256 | `B2C334FF6BF1E07DED41B80BD6F4785485650DB6DDBB2740B802930F35237C26` |
| Official portable archive SHA-256 pinned by bootstrap | `764A089809FB1A6F745686CE9F6D3CA83ADCE8FB60FB9A4E2324B63BAAEBAA45` |
| Effective .NET SDK | `10.0.400`, commit `14fbf8d527` |
| MSBuild | `18.9.6+14fbf8d52` |
| .NET host | `10.0.11`, x64, RID `win-x64` |
| `global.json` discovered at | `C:\code\DojoMojo\global.json` |
| Target framework | `net10.0` for Game, Core, and Core.Tests |
| Godot.NET.Sdk | `4.7.1` |
| MSTest.Sdk | `4.1.0` |

The installed executable hash and the archive hash are deliberately different
artifacts. The former identifies the local binary used by the gate; the latter
protects the optional official archive download.

## Verification results

| Check | Result |
| --- | --- |
| `dotnet restore .\DojoMojo.sln` | PASS; all three projects restored from removed output |
| `dotnet format .\DojoMojo.sln --verify-no-changes --no-restore` | PASS |
| `dotnet build .\DojoMojo.sln -c Debug --no-restore` | PASS; 0 warnings, 0 errors |
| Core.Tests through Microsoft.Testing.Platform | PASS; 12 passed, 0 failed, 0 skipped |
| `scripts/check-architecture.ps1` | PASS |
| `docs/decisions/validate.ps1` | PASS; 14 records, 0 Exploring |
| `git diff --check` | PASS |
| Godot headless editor `--build-solutions` | PASS; exit 0 |
| Godot headless project run | PASS; `DOJO_FOUNDATION_SMOKE_OK`; exit 0 |
| Temporary-control residue search | PASS; 0 files retained |

The individual documented `build.ps1`, `test.ps1`, and `verify.ps1` entry
points were also exercised from repository-root PowerShell during Phase 5.
Each reports child failures explicitly; `verify.ps1` now checks isolated child
process exit codes rather than depending on PowerShell error-stream behavior.

## Acceptance criteria

| # | Result | Evidence |
| --- | --- | --- |
| 1 | PASS | Godot 4.7.1 imported and built the project without missing-project errors; the user also confirmed the editor running. |
| 2 | PASS | `scripts/build.ps1` builds the root solution; the final gate rebuilt all projects. |
| 3 | PASS | `scripts/test.ps1` runs the headless Core suite; 12/12 pass. |
| 4 | PASS | Core contract tests execute in the ordinary .NET test host without launching Godot. |
| 5 | PASS | Project-file enforcement rejects a declared Godot dependency and the compiled test rejects emitted `Godot*` assembly references. |
| 6 | PASS | Tests cover identity semantics, substituted UTC time, same-process deterministic random substitution and range forwarding, and opaque save version/payload retention. |
| 7 | PASS | Architecture checks prove generated paths ignored and required source/project metadata visible; generated output is absent from Git status. |
| 8 | PASS | README records exact prerequisites and root commands; fresh-shell commands pass. |
| 9 | PASS | `.editorconfig`, `.gitattributes`, `Directory.Build.props`, project files, format verification, and warnings-as-errors enforce the approved policies. |
| 10 | PASS | A temporary Core `GodotSharp` package declaration failed architecture validation for the intended reason, then was removed and the clean check passed. |
| 11 | PASS | `review.md` records the independent review and full principles assessment; accepted fixes were followed by this complete clean-state rerun. |

## Architecture negative controls

All controls were temporary, produced the intended failure, and were removed
before final verification:

- a Core `GodotSharp` package declaration proved the authoritative declared-
  dependency check;
- a synthetic `Godot.NET.Sdk` assembly name proves the compiled predicate's
  red path without making Core unbuildable;
- `ICharacter` under Game proved whole-feature and interface-prefix scope
  enforcement;
- `record struct Tournament` under Game proved record-declaration parsing; and
- a silent architecture-script exit 7 proved `verify.ps1` propagates child
  exit codes.

The clean architecture check also inspects real compiled Core references:
`System.Runtime` and `System.Collections` are present, with no `Godot*`
reference. The assertion therefore filters a real reference list rather than
passing over an empty set.

## Engineering-principles disposition

`review.md` is the detailed canonical review. In summary:

- **KISS/YAGNI:** four small approved contracts; no speculative events,
  persistence implementation, gameplay, factories, managers, or framework.
- **SSOT/DRY:** configuration and versions have clear owners; the small
  topology restatements have different enforcement, approved-design, and
  developer-navigation purposes and are recorded as intentional.
- **SOLID/Clean Architecture:** Game and tests depend inward on Core; Core has
  no engine/project/package dependency. Behavioral contracts are explicit.
- **Justified patterns:** `EntityId<TTag>` is a typed value object;
  `ITimeSource` and `IRandomSource` are current substitution ports;
  `SaveEnvelope<TPayload>` is a concrete immutable version/payload boundary,
  not a speculative extension point. The checked-process helper has four
  current callers. No other production abstraction or pattern was added.
- **SHOULD deviations:** none.

## Plan gates

| Phase | Result | Evidence |
| --- | --- | --- |
| 0 - Git handoff | PASS | User established the feature branch; agents did not mutate Git publication state. |
| 1 - tools/configuration | PASS | `phase1-validation.md`; user checkpoint `d279df3`. |
| 2 - topology/compatibility | PASS | `phase2-validation.md`; user checkpoint `211c240`. |
| 3 - contracts/scope | PASS | Four approved Core contracts compile; prohibited-domain scan passes. |
| 4 - tests/architecture | PASS | 12 tests plus positive and temporary negative controls pass. |
| 5 - developer workflow | PASS | README-only root workflow and exact-failure propagation verified. |
| 6 - review/validation | PASS | Claude Entry 35, Codex Entry 36 rulings, `review.md`, and final clean-state rerun. |

## Dependency and licence inventory

`THIRD_PARTY_NOTICES.md` records sources, purposes, pinned versions, and MIT
licensing for Godot Engine/Godot.NET.Sdk 4.7.1 and MSTest/TestFX 4.1.0, plus
the .NET SDK and its bundled notices. No architecture-test package, gameplay
library, executable, archive, or generated build output is part of the source
handoff.

## Known limits

- The final editor path is intentionally machine-local. The ignored local-path
  option and checksum-pinned bootstrap fallback are documented; the download
  fallback was not executed because the verified editor was already present.
- Headless editor/build/run are automated. Interactive editor launch was
  confirmed by the user but is not an automated visual or gameplay test.
- Random repeatability is claimed only for the test substitute in the same
  process/seed. Cross-platform deterministic simulation remains undecided.
- The save envelope retains a schema-owned integer and opaque payload; it does
  not define a version range, serializer, migrations, storage, or game schema.
- CI, exports/templates, production assets, gameplay, Steam, and mobile remain
  out of scope.

## Git handoff state

Nothing is staged. Phase 1 and Phase 2 checkpoint commits were offered and the
user chose to create `d279df3` and `211c240`; no agent authored a commit. The
final Phase 3-6 scope remains unstaged on `feature/repository-foundation` at
checkpoint HEAD `211c240` for user review and commit.

A worktree-only `M` may appear for `src/DojoMojo.Core/DojoMojo.Core.csproj`
after the temporary package control because of Windows line-ending/stat cache
behavior. Its canonical hash equals `HEAD`, `git diff` contains no change for
it, and it adds no content to the handoff.

**Final disposition: PASS.** The repository foundation is ready for the
user-owned Git checkpoint. This does not approve gameplay or any still-open
design decision.
