[CmdletBinding()]
param(
    [ValidateSet('Debug', 'Release')]
    [string]$Configuration = 'Debug',
    [switch]$NoRestore
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$solutionPath = Join-Path $repositoryRoot 'DojoMojo.sln'
$buildArguments = @('build', $solutionPath, '-c', $Configuration, '--verbosity', 'minimal')

if ($NoRestore) {
    $buildArguments += '--no-restore'
}

& dotnet @buildArguments
if ($LASTEXITCODE -ne 0) {
    throw "Solution build failed with exit code $LASTEXITCODE."
}
