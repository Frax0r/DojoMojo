[CmdletBinding()]
param(
    [switch]$Install
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$expectedVersion = '4.7.1.stable.mono.official.a13da4feb'
$archiveName = 'Godot_v4.7.1-stable_mono_win64.zip'
$archiveUri = "https://github.com/godotengine/godot-builds/releases/download/4.7.1-stable/$archiveName"
$expectedArchiveSha256 = '764A089809FB1A6F745686CE9F6D3CA83ADCE8FB60FB9A4E2324B63BAAEBAA45'
$installRoot = Join-Path $repositoryRoot '.tools\godot\4.7.1'
$downloadRoot = Join-Path $repositoryRoot '.tools\downloads'
$localPathFile = Join-Path $repositoryRoot '.local\godot-path.txt'

$candidatePaths = [System.Collections.Generic.List[string]]::new()

function Add-GodotCandidate {
    param([AllowNull()][AllowEmptyString()][string]$Path)

    if ([string]::IsNullOrWhiteSpace($Path)) {
        return
    }

    $expandedPath = [Environment]::ExpandEnvironmentVariables($Path.Trim())
    if (Test-Path -LiteralPath $expandedPath -PathType Container) {
        Get-ChildItem -LiteralPath $expandedPath -File -Filter 'Godot_v4.7.1-stable_mono_win64*.exe' |
            Sort-Object @{ Expression = { $_.Name -notlike '*_console.exe' } }, Name |
            ForEach-Object { $candidatePaths.Add($_.FullName) }
        return
    }

    $candidatePaths.Add($expandedPath)
}

function Resolve-VerifiedGodot {
    foreach ($candidate in ($candidatePaths | Select-Object -Unique)) {
        if (-not (Test-Path -LiteralPath $candidate -PathType Leaf)) {
            continue
        }

        $versionOutput = (& $candidate --version 2>&1 | Out-String).Trim()
        if (($LASTEXITCODE -eq 0) -and ($versionOutput -eq $expectedVersion)) {
            return (Resolve-Path -LiteralPath $candidate).Path
        }
    }

    return $null
}

Add-GodotCandidate -Path $env:GODOT4

if (Test-Path -LiteralPath $localPathFile -PathType Leaf) {
    Add-GodotCandidate -Path (Get-Content -LiteralPath $localPathFile -Raw)
}

Add-GodotCandidate -Path $installRoot
Add-GodotCandidate -Path (Join-Path $installRoot 'Godot_v4.7.1-stable_mono_win64')

$resolvedGodot = Resolve-VerifiedGodot
if ($null -ne $resolvedGodot) {
    Write-Output $resolvedGodot
    return
}

if (-not $Install) {
    throw @"
Godot $expectedVersion was not found.
Set GODOT4 to the .NET editor executable, place its path in the ignored file
.local/godot-path.txt, or rerun this script with -Install after approving the
download.
"@
}

New-Item -ItemType Directory -Path $downloadRoot -Force | Out-Null
New-Item -ItemType Directory -Path $installRoot -Force | Out-Null

$archivePath = Join-Path $downloadRoot $archiveName
Invoke-WebRequest -Uri $archiveUri -OutFile $archivePath -UseBasicParsing

$actualSha256 = (Get-FileHash -LiteralPath $archivePath -Algorithm SHA256).Hash
if ($actualSha256 -ne $expectedArchiveSha256) {
    throw "Godot archive checksum mismatch. Expected $expectedArchiveSha256; found $actualSha256."
}

Expand-Archive -LiteralPath $archivePath -DestinationPath $installRoot -Force
Add-GodotCandidate -Path $installRoot
Add-GodotCandidate -Path (Join-Path $installRoot 'Godot_v4.7.1-stable_mono_win64')

$resolvedGodot = Resolve-VerifiedGodot
if ($null -eq $resolvedGodot) {
    throw "The verified archive was extracted, but Godot $expectedVersion could not be executed."
}

Write-Output $resolvedGodot
