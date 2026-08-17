[CmdletBinding()]
param(
    [switch]$Install
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$gameRoot = Join-Path $repositoryRoot 'game\DojoMojo.Game'
$bootstrapArguments = @()
if ($Install) {
    $bootstrapArguments += '-Install'
}

$godot = & powershell.exe -NoProfile -File (Join-Path $PSScriptRoot 'bootstrap-godot.ps1') @bootstrapArguments
if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace(($godot | Out-String))) {
    throw 'Godot discovery failed.'
}
$godotPath = ($godot | Select-Object -Last 1).ToString().Trim()

& $godotPath --headless --editor --path $gameRoot --build-solutions --quit
if ($LASTEXITCODE -ne 0) {
    throw "Godot editor build failed with exit code $LASTEXITCODE."
}

$smokeOutput = @(& $godotPath --headless --path $gameRoot 2>&1)
$smokeExitCode = $LASTEXITCODE
$smokeOutput | ForEach-Object { Write-Output $_ }

if ($smokeExitCode -ne 0) {
    throw "Godot smoke run failed with exit code $smokeExitCode."
}
if (($smokeOutput -join [Environment]::NewLine) -notmatch 'DOJO_FOUNDATION_SMOKE_OK') {
    throw 'Godot smoke run did not emit DOJO_FOUNDATION_SMOKE_OK.'
}

$godotVersion = (& $godotPath --version | Out-String).Trim()
Write-Output "Godot verification passed with $godotVersion."
