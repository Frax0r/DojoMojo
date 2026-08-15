[CmdletBinding()]
param(
    [ValidateSet('Debug', 'Release')]
    [string]$Configuration = 'Debug'
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$solutionPath = Join-Path $repositoryRoot 'DojoMojo.sln'
$gameRoot = Join-Path $repositoryRoot 'game\DojoMojo.Game'

function Invoke-CheckedPowerShellScript {
    param(
        [Parameter(Mandatory)][string]$Path,
        [AllowEmptyCollection()][string[]]$Arguments = @()
    )

    $processArguments = @('-NoProfile', '-File', $Path) + $Arguments
    & powershell.exe @processArguments
    if ($LASTEXITCODE -ne 0) {
        throw "Script '$Path' failed with exit code $LASTEXITCODE."
    }
}

$dotnetVersion = (& dotnet --version | Out-String).Trim()
if ($LASTEXITCODE -ne 0 -or $dotnetVersion -notmatch '^10\.0\.') {
    throw "Expected a .NET 10 SDK selected by global.json; found '$dotnetVersion'."
}

$godot = & (Join-Path $PSScriptRoot 'bootstrap-godot.ps1')
if ($LASTEXITCODE -ne 0) {
    throw 'Godot discovery failed.'
}

& dotnet restore $solutionPath --verbosity minimal
if ($LASTEXITCODE -ne 0) {
    throw "Solution restore failed with exit code $LASTEXITCODE."
}

& dotnet format $solutionPath --verify-no-changes --no-restore
if ($LASTEXITCODE -ne 0) {
    throw "Formatting verification failed with exit code $LASTEXITCODE."
}

Invoke-CheckedPowerShellScript (Join-Path $PSScriptRoot 'build.ps1') @(
    '-Configuration', $Configuration, '-NoRestore'
)
Invoke-CheckedPowerShellScript (Join-Path $PSScriptRoot 'test.ps1') @(
    '-Configuration', $Configuration, '-NoBuild', '-NoRestore'
)
Invoke-CheckedPowerShellScript (Join-Path $PSScriptRoot 'check-architecture.ps1')
Invoke-CheckedPowerShellScript (Join-Path $repositoryRoot 'docs\decisions\validate.ps1')

& git -C $repositoryRoot diff --check
if ($LASTEXITCODE -ne 0) {
    throw "Git whitespace validation failed with exit code $LASTEXITCODE."
}

& $godot --headless --editor --path $gameRoot --build-solutions --quit
if ($LASTEXITCODE -ne 0) {
    throw "Godot editor build failed with exit code $LASTEXITCODE."
}

$smokeOutput = @(& $godot --headless --path $gameRoot 2>&1)
$smokeExitCode = $LASTEXITCODE
$smokeOutput | ForEach-Object { Write-Output $_ }

if ($smokeExitCode -ne 0) {
    throw "Godot smoke run failed with exit code $smokeExitCode."
}
if (($smokeOutput -join [Environment]::NewLine) -notmatch 'DOJO_FOUNDATION_SMOKE_OK') {
    throw 'Godot smoke run did not emit DOJO_FOUNDATION_SMOKE_OK.'
}

Write-Output "Foundation verification passed with .NET $dotnetVersion and Godot 4.7.1."
