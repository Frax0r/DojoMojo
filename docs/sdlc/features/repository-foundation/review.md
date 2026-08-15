# Review — Repository Foundation

## Metadata

- **Feature:** `repository-foundation`
- **Date:** 2026-08-15
- **Stage:** Phase 6 independent review and Codex integration
- **Disposition:** PASS after accepted fixes; proceed to clean-state validation
- **Independent review:** Claude Entry 35

## Challenge rulings

1. **C1 — Accepted.** Declared dependencies and emitted runtime references are
   different controls. The project-file check is authoritative for a declared
   dependency; the compiled reflection test is authoritative for emitted
   runtime references. The plan now states that split
   (`plan.md:141`), the compiled predicate has a synthetic red-path test
   (`tests/DojoMojo.Core.Tests/Architecture/CoreDependencyTests.cs:18`), and a
   temporary `GodotSharp` package declaration made the project check fail.
2. **C2 — Accepted.** Out-of-scope declarations are now scanned across Core,
   Game, and Core.Tests (`scripts/check-architecture.ps1:90`). A temporary
   `ICharacter` under Game failed the check.
3. **C3 — Accepted.** Declared identifiers are extracted and compared directly,
   including an interface `I` prefix (`scripts/check-architecture.ps1:104`).
   Record, record class, and record struct forms are covered; a temporary
   `record struct Tournament` under Game failed the check.
4. **C4 — Accepted.** Repository scripts now run in isolated child PowerShell
   processes with explicit exit-code guards (`scripts/verify.ps1:14`). A
   temporary silent exit 7 in the architecture child stopped verification for
   that exact exit code.
5. **C5 — Accepted.** `ITimeSource` requires zero offset
   (`src/DojoMojo.Core/Time/ITimeSource.cs:8`). `IRandomSource` defines a
   non-empty half-open range and its error contract
   (`src/DojoMojo.Core/Randomness/IRandomSource.cs:8`); the test substitute
   enforces it and the suite covers the equal-bound failure.
6. **C6 — Accepted as clarification.** No positive-version invariant was
   approved. The envelope now states that it retains the schema-owned integer
   exactly and does not interpret its range
   (`src/DojoMojo.Core/Persistence/SaveEnvelope.cs:9`). Adding a guard would
   invent persistence policy.
7. **C7 — Rejected as a defect; overlap recorded as intentional.** The
   architecture checker owns the exact required-file enforcement list. The
   synthesis owns the approved target shape, while the README gives developers
   a four-directory conceptual map. They differ in granularity and consumer and
   are not three competing canonical inventories. Deriving contract/test files
   from the solution would weaken existence enforcement because those files are
   not solution entries.

## Engineering-principles review

- **KISS/YAGNI — PASS.** Production Core contains four small approved contracts
  and no domain event, gameplay type, production clock/RNG, serializer,
  migration, storage provider, factory, manager, or generic framework.
- **SSOT/DRY — PASS.** Versions are pinned in their owning project/tool files;
  documentation routes to those values. Small build/test wrappers intentionally
  retain their distinct commands. The expected-file enforcement overlap is
  justified above rather than abstracted into a manifest with no other consumer.
- **SOLID — PASS.** Identity, wall time, randomness, and save metadata each own
  one responsibility. The two interfaces exist for current test substitution
  and edge dependency inversion, not one-interface-per-class ceremony. Their
  behavioral contracts are explicit after C5.
- **Clean Architecture — PASS.** Game and Core.Tests depend inward on Core; Core
  has no project/package/Godot dependency. The compiled test checks emitted
  references and the repository script checks declared/source boundaries.
- **Patterns and abstractions — PASS.** `EntityId<TTag>` is the approved typed
  value-object pattern for identity separation. `ITimeSource` and
  `IRandomSource` are approved ports for required substitutes.
  `SaveEnvelope<TPayload>` is a concrete immutable version/payload boundary,
  not an extension-point abstraction. The script-local checked-process helper
  has four current callers and exists solely to make exit propagation explicit.
- **Should-rule deviations:** none. Windows PowerShell orchestration is an
  approved current-environment choice; plain .NET and Godot commands remain
  documented for later environments.

No blocker remains from the independent review. Final validation must run from
clean generated state after these code-changing fixes.
