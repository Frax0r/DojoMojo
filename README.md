# DojoMojo

`DojoMojo` is the internal codename for a pre-production martial-arts RPG and
dojo-management game. The public title remains undecided. This repository
currently contains only the Godot/.NET foundation and decision-neutral Core
contracts; it does not yet contain gameplay.

## Prerequisites

- Windows PowerShell 5.1 or newer.
- .NET SDK 10.0.400 or another allowed 10.0 feature band selected by
  `global.json`.
- Godot 4.7.1 stable .NET x86_64.

Run every command below from the repository root.

## Configure Godot

The repository does not store a developer-specific editor path. Use either the
current shell:

```powershell
$env:GODOT4 = 'C:\path\to\Godot_v4.7.1-stable_mono_win64_console.exe'
```

or put that path on one line in the ignored file `.local\godot-path.txt`.
Confirm discovery with:

```powershell
.\scripts\bootstrap-godot.ps1
```

If Godot is not already available, the explicit fallback downloads the official
archive, verifies its pinned checksum, and extracts it under ignored `.tools\`:

```powershell
.\scripts\bootstrap-godot.ps1 -Install
```

## Open, build, test, and verify

Open the project:

```powershell
$godot = .\scripts\bootstrap-godot.ps1
& $godot --editor --path .\game\DojoMojo.Game
```

Run the developer entry points:

```powershell
.\scripts\build.ps1
.\scripts\test.ps1
.\scripts\verify.ps1
```

`verify.ps1` is the complete local foundation gate. It checks tools and
formatting, restores and builds the solution, runs headless tests, validates
architecture and decision documents, checks Git whitespace, builds through the
Godot editor, and runs the C# smoke scene headlessly.

The wrappers orchestrate these ordinary commands rather than replacing them:

```powershell
dotnet restore .\DojoMojo.sln
dotnet format .\DojoMojo.sln --verify-no-changes --no-restore
dotnet build .\DojoMojo.sln -c Debug --no-restore
dotnet test .\tests\DojoMojo.Core.Tests\DojoMojo.Core.Tests.csproj -c Debug --no-build --no-restore
.\scripts\check-architecture.ps1
.\docs\decisions\validate.ps1
git diff --check

$godot = .\scripts\bootstrap-godot.ps1
& $godot --headless --editor --path .\game\DojoMojo.Game --build-solutions --quit
& $godot --headless --path .\game\DojoMojo.Game
```

## Repository layout

```text
game/DojoMojo.Game/       Godot project and engine-facing code
src/DojoMojo.Core/        Godot-independent foundation contracts
tests/DojoMojo.Core.Tests Headless Core and architecture tests
scripts/                  Bootstrap and verification entry points
docs/                     Design, decisions, standards, and SDLC evidence
```

Generated `.godot`, `.tools`, `bin`, `obj`, `TestResults`, coverage, IDE, and
log files are ignored. Godot source metadata such as `project.godot`, scenes,
scripts, and `.cs.uid` files is source and should remain visible to Git.

## Troubleshooting

- **Wrong SDK:** run `dotnet --version` from the repository root. It must select
  a .NET 10 SDK allowed by `global.json`.
- **Godot not found:** set `GODOT4`, create `.local\godot-path.txt`, or invoke
  the explicit `-Install` fallback.
- **Restore failure:** confirm NuGet access, then rerun `dotnet restore
  .\DojoMojo.sln` to expose the package error directly.
- **Formatting failure:** run `dotnet format .\DojoMojo.sln`, inspect the diff,
  and rerun verification.
- **Generated files in status:** do not stage build output. Run
  `git check-ignore -v <path>` to identify the governing ignore rule.

Export templates, production assets, CI/provider configuration, Steam/mobile
integration, final persistence/content formats, and gameplay systems remain
outside this repository-foundation feature.
