# Repository Foundation

## Metadata

- **Feature slug:** `repository-foundation`
- **Status:** Approved
- **Created:** 2026-08-15
- **Approved:** 2026-08-15 by explicit user approval
- **Amended:** 2026-08-15 by explicit user direction to make the shared
  engineering principles canonical; reconciled with Claude Entry 24 before
  plan approval
- **Proposed working branch:** `feature/repository-foundation` after a
  user-owned Git handoff from the documentation feature
- **Implementation authority:** Not granted until requirement, assessment,
  synthesis/plan, and explicit plan approval gates pass

## Purpose

Create the smallest reliable Godot/C# repository foundation on which later game
decisions can be implemented and tested without coupling simulation logic to the
engine or silently deciding unresolved gameplay systems.

This feature is infrastructure, not a gameplay prototype. It should make future
work cheap to start, easy to validate headlessly, and safe to revise.

## User outcome

After this feature, a developer should be able to clone the repository, follow
one short setup guide, open the Godot project, build the solution, and run a
headless core test suite. Future domain features should have clear places to
live and automated checks that prevent Godot presentation concerns from leaking
into the pure simulation core.

## In scope

1. Verify locally installed Godot and .NET tooling and select a compatible,
   supportable baseline using official Godot guidance during assessment.
2. Establish this intended repository shape, adjusting only when assessment
   proves a Godot-native constraint:

   ```text
   DojoMojo.sln
   game/DojoMojo.Game/       Godot presentation and adapters
   src/DojoMojo.Core/        pure .NET simulation contracts
   tests/DojoMojo.Core.Tests/ headless core tests
   ```

   `DojoMojo` is the repository's internal codename, not an acceptance of the
   public product title. `DD-014` remains Open, and a later public title change
   does not require these internal identifiers to be renamed automatically.

3. Add repository-local build, test, formatting, and setup commands with a
   concise developer README.
4. Ignore Godot import/cache output, .NET build output, local editor state, and
   other generated files while preserving source assets and project metadata.
5. Enforce the boundary that `DojoMojo.Core` has no Godot dependency and can be
   tested without launching the engine.
6. Add only these decision-neutral core seams:

   - opaque, strongly typed identity primitives;
   - injected time and random-source interfaces that support repeatable test
     substitution without promising cross-platform simulation determinism;
   - an immutable versioned save envelope whose payload schema remains opaque;
   - representative tests proving those contracts and architecture boundaries.

7. Establish consistent nullable-reference, warning, namespace, line-ending,
   and formatting defaults suitable for the selected C#/.NET baseline.
8. Apply the accepted cross-technology standard at
   `docs/standards/ENGINEERING-PRINCIPLES.md`, including explicit
   KISS/YAGNI/SSOT/DRY/SOLID/Clean-Architecture review without introducing
   abstractions or design patterns unsupported by a current boundary or need.

## Explicitly out of scope

- `Character`, `Dojo`, `Technique`, `Tournament`, `GameClock`, or other
  substantive domain entities and behaviour.
- Combat, training, progression, economy, calendar rules, ageing, events,
  relationships, AI, content authoring, or save payload schemas.
- A domain-event contract, concrete domain events, or event bus until a feature
  has a real producer, consumer, or dispatch boundary.
- Gameplay scenes, production UI, shaders, final rendering, pixel-art assets,
  audio, Steam integration, or mobile support.
- Selecting a final content format, persistence implementation, CI provider,
  Git LFS policy, or third-party gameplay library.
- Building the first playable prototype.
- Staging, committing, pushing, merging, opening a PR, or changing repository
  settings; Git publication remains user-owned.

## Functional acceptance criteria

1. The selected Godot .NET project opens without missing-project errors on the
   verified baseline.
2. One documented command builds all C# projects from the repository root.
3. One documented command runs the headless core test suite from the repository
   root.
4. A clean test proves the core project loads and executes without Godot.
5. An automated architecture check fails if a Godot dependency is introduced
   into the core project.
6. Contract tests cover identity value semantics, same-process/same-seed random
   substitution, time-source substitution, save-envelope version retention,
   without adding gameplay rules or claiming cross-platform reproducibility.
7. Generated Godot/.NET/editor artifacts do not appear as intended source files
   in a repository status check, and negative ignore checks prove that source
   assets and required Godot/project metadata remain visible to version control.
8. Setup documentation states exact verified prerequisites and commands rather
   than assuming global machine state, and every documented command succeeds
   when followed from a clean repository-root PowerShell session.
9. Nullable-reference, warning, line-ending, namespace, deterministic-build,
   and formatting policies are enforced by repository configuration and the
   verification command.
10. The architecture check is demonstrated by a temporary negative control that
    fails when a Godot dependency is introduced into Core and passes after the
    control is removed without retaining that mutation.
11. Review records an explicit pass against the canonical engineering standard,
    names the justification for every material abstraction or pattern, and the
    full affected validation gate is rerun after final simplification changes.

## Quality requirements

- Prefer Godot-generated native project metadata where the engine owns the
  format; do not handcraft incompatible project files.
- Use the minimum dependency set justified by assessment. Every added package
  must have a stated purpose, licence compatibility check, and version rationale.
- Tests must be repeatable, fast, and runnable without a display server.
  Randomness claims are limited to same-process/same-seed substitution pending
  `DD-011`; cross-platform deterministic simulation is not promised here.
- Public contracts receive concise intent documentation; avoid speculative
  abstractions and generic framework building.
- `SaveEnvelope<TPayload>` is a concrete version/payload boundary required by
  this feature, not a persistence extension point: the version must travel with
  its opaque payload independent of a future serializer. A raw payload is the
  simpler rejected alternative because it cannot meet the version-retention
  acceptance criterion. Serializer, migration, storage, and game schema remain
  out of scope.
- KISS/YAGNI constrain SOLID and DRY: dependency inversion protects real
  boundaries, while superficial similarity or hypothetical reuse does not
  justify a shared abstraction.
- Repository paths and commands must work on the current Windows development
  environment, while avoiding unnecessary OS-specific source design.

## Required assessment questions

Before planning implementation, determine:

1. Which Godot .NET editor and .NET SDK versions are actually installed?
2. Which compatible supported baseline should the repository select?
3. Should Godot generate the initial solution/project files, and what can be
   validated without launching a GUI?
4. Which test framework and architecture-test mechanism add the least justified
   dependency weight?
5. Which files are generated by the selected Godot version and must be ignored?
6. Can all required checks run from PowerShell and ordinary `dotnet` commands?

## Dependencies and decision boundaries

- The neutral design and decision system must exist first; it does.
- `DD-011` remains Open. This feature may create technical seams only and must
  not claim its scaffolding is the final architecture.
- `DD-012` and `DD-013` remain Open. Current approval gates and user-owned Git
  authority apply operationally without becoming accepted long-term decisions.
- `DD-014` remains Open. `DojoMojo` is only a stable internal repository
  codename; the final public title is independent.
- Substantive gameplay remains gated by `DD-001`, `DD-002`, `DD-010`, `DD-011`,
  `DD-012`, and `DD-013` reaching Provisional or Accepted.

## Validation and handoff

The feature is complete only after independent review, simplification, clean
build/test/architecture evidence, generated-file checks, documentation-command
verification, every approved plan gate, and an explicit user-owned Git handoff.
Passing technical checks does not constitute a gameplay or fun verdict.
