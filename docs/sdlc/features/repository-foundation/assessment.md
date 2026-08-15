# Complexity Assessment — Repository Foundation

## Metadata

- **Feature slug:** `repository-foundation`
- **Assessment date:** 2026-08-15
- **Requirement approval:** Explicitly approved by the user on 2026-08-15
- **Classification:** **COMPLEX**
- **Route:** Orchestration and explicit plan approval before implementation

## Environment evidence

- At assessment time, no Godot executable was found on `PATH`, in installed-app
  registries, Winget, AppX, the default Steam location, `C:\tools`, Downloads,
  or Desktop.
- After assessment, the user downloaded and moved the correct portable editor
  to `C:\Users\edmun\Desktop\GoDot`. Its console executable reports
  `4.7.1.stable.mono.official.a13da4feb`. This machine-specific path is evidence,
  not committed configuration.
- Installed x64 SDKs are .NET `9.0.101`, `10.0.204`, and `10.0.400`.
- Installed runtimes include .NET 8, 9, and 10; no .NET 8 SDK is installed.
- The repository contains no `project.godot`, solution, C# project,
  `global.json`, `.editorconfig`, `Directory.Build.*`, or `.gitignore`.
- HEAD remains `850ead9`; nothing is staged. The approved documentation work is
  still uncommitted on `feature/foundational-design-decisions`.

## Current authoritative compatibility evidence

- Godot `4.7.1` is the current stable maintenance release and the official
  Windows download offers a distinct x86_64 .NET build.
- Godot's C# documentation requires the .NET-enabled editor plus a separately
  installed .NET SDK, and states .NET 8 or later.
- Godot generates its C# project metadata when C# is initialized and documents
  `.godot/**` as generated, ignorable state.
- .NET 10 is active LTS through 2028-11-14; .NET 8 and 9 reach end of support in
  November 2026. The installed `10.0.400` SDK is therefore the supportable local
  baseline to test first.

Sources:

- [Godot 4.7.1 maintenance release](https://godotengine.org/article/maintenance-release-godot-4-7-1/)
- [Godot Windows .NET download](https://godotengine.org/download/windows/)
- [Godot 4.7 C# basics](https://docs.godotengine.org/en/4.7/tutorials/scripting/c_sharp/c_sharp_basics.html)
- [.NET support policy](https://dotnet.microsoft.com/en-us/platform/support/policy/dotnet-core)

## Scoring

Scale: 0 = none, 1 = limited, 2 = material, 3 = extensive.

| Signal | Score | Evidence |
| --- | ---: | --- |
| Scope breadth | 2 | Engine project, solution, core, tests, tooling, formatting, docs, and ignores. |
| Cross-system impact | 2 | Godot metadata, MSBuild, NuGet/test runner, scripts, editor, and Git hygiene must agree. |
| Data/schema and save impact | 1 | Only typed identity and an opaque versioned envelope are permitted; domain-event contracts are deferred until a real boundary exists. |
| Security/reversibility/commercial risk | 2 | Downloads executable tooling and establishes long-lived repository conventions; still reversible before gameplay. |
| Uncertainty | 2 | Godot is absent; .NET 10 compatibility, generated layout, and headless initialization require evidence. |
| Integration complexity | 3 | A Godot-owned C# project must coexist with a pure core, root solution, headless tests, and enforced dependency direction. |
| **Total** | **12 / 18** | **COMPLEX** |

Classification: 0–5 Simple; 6–11 Moderate; 12–18 Complex.

## Principal risks

1. Handcrafted Godot metadata may diverge from what 4.7.1 generates.
2. Targeting .NET 10 may expose a Godot integration issue despite satisfying
   the documented .NET 8-or-later prerequisite.
3. A test or architecture framework can add more dependency surface than the
   tiny foundation needs.
4. A generic “core framework” can accidentally encode unresolved gameplay.
5. Downloaded engine binaries or `.godot/**` state can pollute version control.
6. Starting code on the current uncommitted documentation branch would weaken
   the intended feature boundary and user-owned Git handoff.

## Controls

- Pin the stable Godot .NET build and .NET SDK; verify both before scaffolding.
- Let Godot initialize engine-owned C# metadata, then inspect it before adding
  the root solution.
- Put .NET 10 behind an immediate editor/headless/build smoke gate. Failure
  stops implementation and returns to planning; there is no silent fallback.
- Treat the target framework as one project-graph decision. A .NET 8 fallback
  would retarget all three projects and install the currently absent .NET 8 SDK.
- Use one test SDK and no separate architecture-test package.
- Review every core type against the explicit out-of-scope list.
- Ignore local tooling, Godot cache, and .NET outputs before they are generated.
- Require a user-owned commit/branch handoff before implementation begins.
- Treat `DojoMojo` as a stable internal codename, not the unresolved public
  title governed by `DD-014`; do not couple ordinary title changes to assembly
  and namespace renames.

## Routing decision

Route to **orchestration**. Produce a synthesis and phased plan, then stop for
explicit plan approval. Even after approval, repository implementation waits
for the user-owned Git handoff and any required executable-download approval.
