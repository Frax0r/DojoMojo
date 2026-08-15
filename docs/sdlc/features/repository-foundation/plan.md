# Plan — Repository Foundation

## Metadata

- **Feature slug:** `repository-foundation`
- **Classification:** Complex, 12/18
- **Status:** Approved for implementation
- **Approved:** 2026-08-15 by explicit user approval
- **Review revision:** Claude R1-R7 and Entry 24 C1-C4 integrated by Codex on
  2026-08-15
- **Implementation authority:** Granted for the phased scope below; Git
  publication and gameplay work remain unauthorised

## Approved-scope target

Establish a reproducible Godot 4.7.1 .NET / .NET 10 repository skeleton, pure
core, headless MSTest suite, decision-neutral contracts, architecture checks,
developer commands, and the accepted engineering-principles quality gate.
Create no gameplay or substantive domain model.

## Phase 0 — User-owned Git handoff

1. Re-run decision and documentation validation.
2. Present the complete current working-tree scope to the user.
3. The user reviews, stages, and commits the foundational documentation work.
4. The user creates `feature/repository-foundation` from that commit, or grants
   Codex exact local branch authority separately.
5. Record the resulting base SHA and working branch in `workflow-state.json`.

**Gate:** clean, explained repository state on the intended feature branch.
Codex does not stage, commit, push, merge, or mutate refs under this plan.

## Phase 1 — Pin and bootstrap tools

**Implementation status:** Complete; validation PASS on 2026-08-15. Evidence:
`phase1-validation.md`. User-owned checkpoint committed as `d279df3`.

1. Add `global.json` for SDK `10.0.400`, `rollForward: latestFeature`, and no
   prerelease SDK.
2. Add `.gitignore` before generating output, covering `.tools/`, `.godot/`,
   .NET outputs, test results, IDE state, logs, and OS noise without hiding
   source assets or Godot metadata.
3. Add `.gitattributes`, `.editorconfig`, and `Directory.Build.props` with UTF-8,
   LF, nullable enabled, implicit usings, deterministic builds, warnings as
   errors for repository projects, and consistent namespaces.
4. Add `scripts/bootstrap-godot.ps1` for the official Godot 4.7.1 stable .NET
   x86_64 portable archive as a fallback. First discover `GODOT4` or ignored
   local configuration; accept the user's verified Desktop copy without
   committing its path. If no suitable editor exists, download only after
   sandbox approval, verify the official SHA-256 value, extract to ignored
   `.tools/godot/4.7.1/`, and avoid changing global PATH.
5. Record Godot, Godot.NET.Sdk, .NET, and MSTest purposes, versions, sources,
   and licences in developer documentation/third-party notices.

**Gate:** the selected external or repository-local Godot reports 4.7.1 stable
with .NET support;
`dotnet --version` resolves an allowed 10.0 feature band; generated output is
ignored; no executable is committed.

Pause and offer the user exact commands for an optional checkpoint commit of
the pinned configuration/bootstrap surface. Codex does not perform the commit.

## Phase 2 — Initialize the Godot and .NET topology

**Implementation status:** Complete; compatibility gate PASS on 2026-08-15.
Evidence: `phase2-validation.md`. User-owned checkpoint committed as `211c240`.

1. Create `game/DojoMojo.Game/project.godot` and initialize the C# project using
   the official Godot .NET editor rather than inventing engine-owned metadata.
2. Add a foundation-only `FoundationSmoke` Node and scene solely to prove C#
   loading; it contains no input, rendering design, game state, or gameplay.
3. Inspect and preserve the Godot-generated `DojoMojo.Game.csproj`, pin its
   Godot SDK to 4.7.1, and target `net10.0`.
4. Create `src/DojoMojo.Core/DojoMojo.Core.csproj` and
   `tests/DojoMojo.Core.Tests/DojoMojo.Core.Tests.csproj`, both targeting
   `net10.0`; use `MSTest.Sdk/4.1.0` for tests.
5. Create root `DojoMojo.sln` explicitly in `.sln` format and add all three
   projects. Remove only a redundant generated solution after proving Godot
   editor and build behavior are unchanged.
6. Treat `DojoMojo` as the stable internal codename only. Record that `DD-014`
   still governs the public title and does not require automatic assembly,
   namespace, or folder renames.

**Compatibility smoke gate:** restore/build the root solution; run the Godot
editor headlessly against the project; build scripting solutions; run the smoke
scene headlessly and require a clean exit. If any .NET 10/Godot integration step
fails, stop and return to planning. Do not silently retarget .NET 8 or 9.
The only pre-agreed fallback shape is to install a .NET 8 SDK and retarget all
three projects together to `net8.0`; it still requires a revised plan and
explicit approval before use.

On a passing smoke gate, pause and offer exact user-owned checkpoint commands
for the engine-generated project topology before adding core contracts.

## Phase 3 — Add decision-neutral core contracts

**Implementation status:** Complete; compile and prohibited-scope gate PASS on
2026-08-15. Phase 4 owns behavioral and architectural test evidence.

Before adding a contract, apply
`docs/standards/ENGINEERING-PRINCIPLES.md`: record the present dependency
boundary or substitution need it serves. Do not create companion interfaces,
base classes, factories, managers, or utilities merely to make the topology
look patterned.

Implement only:

1. `EntityId<TTag>` immutable Guid-backed value semantics, with no production
   domain tags.
2. `ITimeSource` UTC wall-time seam, explicitly separate from game time.
3. `IRandomSource` minimal substitution seam; test fakes prove same-process,
   same-seed repeatability without choosing a production RNG algorithm or
   promising cross-platform deterministic simulation.
4. `SaveEnvelope<TPayload>` immutable version plus opaque payload. It is a
   concrete current contract: version and payload travel together independent
   of a future serializer. A raw payload was considered and rejected because it
   cannot satisfy version retention. Add no serializer, migration policy,
   filename, storage provider, or game schema.

Defer `IDomainEvent` and all concrete events/event-bus work until a feature has
a real producer, consumer, or dispatch boundary. A test-only event is not a
current consumer and does not justify the abstraction.

Add concise XML documentation only where intent/boundary is not obvious.

**Gate:** source search and review find none of the prohibited domain types or
behaviours; core compiles without Godot.

## Phase 4 — Test and enforce boundaries

**Implementation status:** Complete; 12 tests, architecture checks, and the
temporary negative-control gate PASS on 2026-08-15.

Add headless tests for:

- identity equality, inequality, empty-value policy, and formatting;
- substituted wall time;
- deterministic random substitution and requested range forwarding;
- save-envelope version/payload retention and immutable surface;
- compiled Core assembly references containing no `Godot*` assembly. This test
  is authoritative for the emitted runtime dependency boundary. The project
  file check is authoritative for declared dependency introduction and owns the
  temporary project-dependency negative control; the compiled predicate also
  has a synthetic red-path test.

Add a dependency-free PowerShell architecture check for complementary facts
the compiled reflection test cannot see:

- project-reference direction;
- Core has no Godot SDK/package/reference or `using Godot` source;
- no prohibited production domain filenames/types were introduced;
- `.godot`, `.tools`, `bin`, `obj`, and test results are untracked/ignored; and
- all expected foundation files exist.

**Gate:** tests fail when the boundary is deliberately violated in a temporary
negative control, then pass after the control is removed without retaining that
mutation.

## Phase 5 — Developer workflow and documentation

**Implementation status:** Complete; fresh-shell bootstrap/build/test and full
verification gate PASS on 2026-08-15. Interactive editor opening was previously
confirmed by the user; the same editor path passes headless build and smoke.

1. Add root PowerShell commands:
   - `scripts/build.ps1`
   - `scripts/test.ps1`
   - `scripts/verify.ps1`
2. `verify.ps1` runs tool checks, formatting verification, restore/build,
   headless tests, architecture validation, and the Godot headless smoke.
   It orchestrates rather than reimplements checks.
3. Add a concise root `README.md` describing prerequisites, bootstrap, open,
   build, test, verify, layout, generated files, and troubleshooting.
4. Document that export templates, CI, binary assets/LFS, gameplay, and mobile
   remain outside this feature.
5. Run every documented command from a clean PowerShell session at repository
   root and correct documentation drift.
6. Document the underlying plain `dotnet` and Godot CLI commands beside the
   PowerShell wrappers so future CI or non-Windows orchestration can invoke the
   same checks directly.

**Gate:** a developer can follow only the README to bootstrap and verify the
foundation; commands report exact failures and return non-zero on error.

## Phase 6 — Review, simplification, and validation

**Implementation status:** Complete; independent review, integration, and final
clean-state validation PASS. Evidence: `review.md`, `validation.md`, and channel
Entries 35-37.

1. Review scope, correctness, dependency direction, generated-file hygiene,
   public API size, version consistency, command portability, and every
   applicable MUST/SHOULD rule in
   `docs/standards/ENGINEERING-PRINCIPLES.md`.
2. Remove speculative helpers, duplicate configuration, unnecessary package
   references, and abstractions or patterns without a current justified
   boundary, variation, or test seam. Record intentional duplication and
   justified SHOULD deviations.
3. Re-run the complete verification from a clean generated state after the
   final code-changing simplification.
4. Write `validation.md` with exact commands, versions, outputs, known limits,
   and PASS/FAIL against every requirement criterion and every phase gate in
   this approved plan.
5. On PASS, hand the unstaged diff and exact user-owned Git commands to the
   user. Never commit automatically.

## Required implementation evidence

- Godot executable version and SHA-256.
- `dotnet --info` and effective SDK selected by `global.json`.
- Root restore/build/test/format results.
- Godot headless editor/build/smoke results.
- Architecture positive and temporary negative-control results.
- Explicit KISS/YAGNI/SSOT/DRY/SOLID/Clean-Architecture review, with every
  material abstraction or pattern and its justification listed.
- Ignore checks for every generated directory.
- Licence/source inventory for Godot, Godot.NET.Sdk, and MSTest.
- Evidence that Phase 1 and Phase 2 checkpoint commits were offered, with the
  user's choice recorded; no agent-authored commit.
- Working-tree and staging status before handoff.

## Explicit non-authority

Approval does not authorise gameplay, production assets, export templates,
Steam/mobile integration, CI/provider setup, Git staging/commit/push/merge,
final content/persistence formats, concrete domain entities/events, or a silent
toolchain fallback. Any material compatibility failure returns to this plan.
