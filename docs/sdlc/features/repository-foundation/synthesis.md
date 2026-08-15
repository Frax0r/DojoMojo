# Synthesis — Repository Foundation

## Objective

Create a reproducible Godot/C# repository skeleton with a pure headless core and
tests, while keeping every unresolved gameplay choice outside the foundation.

## Evidence-led baseline

### Engine

Use **Godot 4.7.1 stable, .NET, Windows x86_64**. It is the current stable
maintenance release, is explicitly recommended for adoption by the Godot team,
and has an official C#-enabled download. Do not use the Steam, Epic, or itch
edition because Godot states that digital-store editions do not include .NET
support.

The current machine now has the verified portable editor at
`C:\Users\edmun\Desktop\GoDot`; its console build reports
`4.7.1.stable.mono.official.a13da4feb`. Repository commands discover an
external editor through `GODOT4` or ignored local configuration and never
commit that personal path. An official checksum-verifying bootstrap to ignored
`.tools/godot/4.7.1/` remains the reproducible fallback for other machines.

### .NET

Pin **.NET SDK 10.0.400** in `global.json`, allowing later 10.0 feature bands
but no prerelease SDK. Target **`net10.0`** consistently across the Godot, core,
and test projects. This uses the installed active LTS line rather than starting
on .NET 8/9 shortly before their November 2026 support end.

Godot documents .NET 8 or later, but the exact 4.7.1 + `net10.0` combination is
not yet locally proven. It therefore receives the first implementation smoke
gate: initialize with the official editor, restore/build, reopen headlessly,
and exercise the smoke project. Any failure stops and returns to planning.

The target framework is coupled across the graph: the Godot project cannot
reference a Core project targeting a higher TFM. A fallback therefore means
retargeting Godot, Core, and tests together. The only pre-agreed candidate is
`net8.0`, which also requires installing the absent .NET 8 SDK. It is not
automatic: failure returns to a revised plan and explicit approval.

### Tests

Use **MSTest.Sdk 4.1.0** with Microsoft.Testing.Platform. Microsoft's current
guidance recommends the SDK project style because it supplies aligned defaults
with a small project file. MSTest is cross-platform, supported, and MIT-licensed.
Use no coverage or architecture-test package in this feature.

Sources:

- [MSTest getting started](https://learn.microsoft.com/en-gb/dotnet/core/testing/unit-testing-mstest-getting-started)
- [Microsoft TestFX repository and licence](https://github.com/microsoft/testfx)
- [`dotnet test` and Microsoft.Testing.Platform](https://learn.microsoft.com/en-us/dotnet/core/tools/dotnet-test)

## Repository topology

```text
DojoMojo.sln
global.json
Directory.Build.props
.editorconfig
.gitattributes
.gitignore
README.md
scripts/
  bootstrap-godot.ps1
  build.ps1
  test.ps1
  verify.ps1
game/DojoMojo.Game/
  project.godot
  DojoMojo.Game.csproj
  FoundationSmoke.tscn
  FoundationSmoke.cs
src/DojoMojo.Core/
  DojoMojo.Core.csproj
  Identity/
  Time/
  Randomness/
  Persistence/
  Events/
tests/DojoMojo.Core.Tests/
  DojoMojo.Core.Tests.csproj
  Architecture/
  Identity/
  Time/
  Randomness/
  Persistence/
  Events/
```

`.tools/**`, `.godot/**`, `bin/**`, `obj/**`, editor state, logs, test results,
and OS noise are ignored. Source project metadata, scenes, scripts, and assets
remain tracked.

## Initialization strategy

1. Create the ignore/configuration foundation before running either tool.
2. Bootstrap the official portable Godot .NET editor and verify its version.
3. Create a minimal `project.godot` as supported by Godot's command-line
   documentation, then initialize C# through the editor with one non-gameplay
   smoke Node/scene.
4. Preserve the Godot-generated `.csproj`; inspect its SDK and generated
   solution before applying the approved `net10.0` target.
5. Create the root `DojoMojo.sln` explicitly in legacy `.sln` format and add the
   Godot, core, and test projects. Remove a redundant game-local solution only
   after verifying Godot does not require it.

The smoke scene proves editor/C# integration only. It has no player controls,
art, simulation, or gameplay and is not the first prototype.

## Core contract boundary

The pure core may contain only:

- `EntityId<TTag>`: an opaque immutable value over `Guid`, with no domain tag
  types supplied by this feature;
- `ITimeSource`: injectable UTC wall-time access, explicitly distinct from a
  future in-game `GameClock`;
- `IRandomSource`: the minimum integer/range operations needed for deterministic
  substitution, with same-process/same-seed repeatability demonstrated by a test
  fake rather than a production game RNG or cross-platform determinism policy;
- `SaveEnvelope<TPayload>`: immutable schema-version metadata around an opaque
  payload, with no serialization format or game-state schema. This is a
  concrete version/payload boundary required by the current acceptance
  criterion: the version travels with the payload independent of a future
  serializer. A raw payload was considered and rejected because it cannot
  prove version retention.

`IDomainEvent` is deferred. With no production event, producer, consumer, or
dispatch boundary, a test-only implementation would validate only an unused
interface. Introduce the event contract with the first feature that has a real
event interaction to shape it.

No Character, Dojo, Technique, Tournament, calendar, economy, combat,
progression, relationship, or content type is permitted.

## Engineering quality baseline

`docs/standards/ENGINEERING-PRINCIPLES.md` is canonical. This foundation applies
Clean Architecture as a dependency rule, not a prescribed layer count: Godot
and platform details remain at the edge, Core owns policy, and headless tests
exercise Core directly. KISS/YAGNI prevent framework-building; SSOT/DRY prevent
duplicated rules; SOLID is applied at demonstrated responsibility and
substitution boundaries.

The four planned Core contracts are justified seams, not a template requiring
an interface for every class. Any additional abstraction or design pattern must
name its current consumer, the boundary or variation it protects, and why the
simpler direct design is insufficient.

## Architecture enforcement

Avoid an architecture-test NuGet package. Enforce the boundary with:

1. Core project references: no Godot SDK/package/project reference.
2. The authoritative runtime boundary test: a compiled test asserting
   `DojoMojo.Core` references no assembly whose name begins with `Godot`.
3. A complementary repository script for facts reflection cannot see: project
   files and references, prohibited source/files, generated-file leakage,
   formatting, expected files, build, and test orchestration.

Dependency direction is one-way:

```text
DojoMojo.Game  --->  DojoMojo.Core
DojoMojo.Core.Tests  --->  DojoMojo.Core
DojoMojo.Core  --->  .NET only
```

## Alternatives considered

### Target .NET 8

This matches Godot's current generated default most conservatively, but the SDK
is not installed and the runtime reaches end of support in November 2026. The
fallback shape is all three projects targeting `net8.0` plus installation of a
.NET 8 SDK. Keep it only as a separately planned and approved response if the
.NET 10 smoke gate fails.

### Target .NET 9

The SDK is installed, but it is STS and reaches end of support at the same time
as .NET 8. It offers no useful foundation advantage over .NET 10 LTS.

### xUnit or NUnit

Both are credible. MSTest.Sdk is preferred here because current Microsoft
tooling supplies an aligned, minimal SDK-style test project and MTP integration.
This is a foundation choice, not a prohibition on reconsidering the test stack
under DD-011/DD-012.

### Architecture-test library

Rejected for this scope. The required invariant is small enough to prove using
reflection and project-file checks without another dependency.

### System-wide Godot installation

Rejected as the reproducibility baseline. A verified ignored portable tool is
easier to pin and does not require administrator or global PATH changes.
The user's external portable copy is supported as a local override; the
repository-local bootstrap remains the reproducible fallback.

## Internal codename and public title

`DojoMojo` remains the internal solution, assembly, namespace, and repository
codename because the repository already uses it. This does not settle `DD-014`.
A later public title change does not trigger an automatic code rename; any such
rename would be a deliberate separately reviewed migration.

## Command portability

PowerShell scripts orchestrate the current Windows workflow but do not own the
checks. The README also exposes underlying `dotnet` and Godot CLI commands so a
later CI/OS decision can call them directly without reimplementing validation.

## Git and sequencing constraint

The current documentation foundation is still uncommitted on
`feature/foundational-design-decisions`. Before implementation, the user should
review and commit that work, then create `feature/repository-foundation` from
the resulting commit. Codex will provide exact commands but will not stage,
commit, or change branches without explicit authority.
