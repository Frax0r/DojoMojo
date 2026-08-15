[CmdletBinding()]
param(
    [ValidateSet('Debug', 'Release')]
    [string]$Configuration = 'Debug',
    [switch]$NoBuild,
    [switch]$NoRestore
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$testProject = Join-Path $repositoryRoot 'tests\DojoMojo.Core.Tests\DojoMojo.Core.Tests.csproj'
$testArguments = @('test', $testProject, '-c', $Configuration, '--verbosity', 'minimal')

if ($NoBuild) {
    $testArguments += '--no-build'
}
if ($NoRestore) {
    $testArguments += '--no-restore'
}

& dotnet @testArguments
if ($LASTEXITCODE -ne 0) {
    throw "Test run failed with exit code $LASTEXITCODE."
}
