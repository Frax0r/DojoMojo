# Repository Foundation Toolchain

## Status and authority

This document records the approved `repository-foundation` implementation
baseline. It does not settle `DD-011` as the final game architecture.

## Pinned baseline

| Tool | Version | Purpose |
| --- | --- | --- |
| Godot .NET editor | 4.7.1 stable, Mono/.NET, Windows x86_64 | Engine-owned project metadata and headless C# smoke validation |
| .NET SDK | 10.0.400, `latestFeature` roll-forward | Build the Game, Core, and Core.Tests projects |
| Godot.NET.Sdk | 4.7.1 | Compile Godot C# integration; added with engine-generated metadata in Phase 2 |
| MSTest.Sdk | 4.1.0 | Headless Core contract and architecture tests; added in Phase 2 |

All projects will target `net10.0`. If the Godot compatibility smoke gate
fails, stop and revise the plan. Do not silently retarget. The only pre-agreed
fallback candidate is installing a .NET 8 SDK and retargeting all projects
together to `net8.0`, which still requires explicit approval.

## Godot discovery

The repository never commits a personal executable path. Run:

```powershell
$env:GODOT4 = 'C:\path\to\Godot_v4.7.1-stable_mono_win64_console.exe'
$godot = & .\scripts\bootstrap-godot.ps1
& $godot --version
```

Alternatively, put the executable or containing directory in the ignored file
`.local/godot-path.txt`. If no verified editor is available, an explicitly
approved download can use:

```powershell
$godot = & .\scripts\bootstrap-godot.ps1 -Install
```

The fallback downloads the official archive into ignored `.tools/**`, verifies
SHA-256
`764A089809FB1A6F745686CE9F6D3CA83ADCE8FB60FB9A4E2324B63BAAEBAA45`,
and refuses to use a mismatched or wrong-version executable.

## Phase 1 verification

From the repository root:

```powershell
dotnet --version
$env:GODOT4 = 'C:\path\to\Godot_v4.7.1-stable_mono_win64_console.exe'
$godot = & .\scripts\bootstrap-godot.ps1
& $godot --version
git check-ignore -v .tools\probe .godot\probe src\probe\bin\probe
git check-ignore -q docs\standards\ENGINEERING-PRINCIPLES.md
if ($LASTEXITCODE -eq 0) { throw 'A source document is incorrectly ignored.' }
```

The final two commands prove generated output is ignored while source remains
visible.
