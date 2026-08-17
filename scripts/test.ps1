[CmdletBinding()]
param(
    [ValidateSet('Debug', 'Release')]
    [string]$Configuration = 'Release',
    [switch]$NoBuild,
    [switch]$NoRestore,
    [string]$ResultsDirectory
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$testProject = Join-Path $repositoryRoot 'tests\DojoMojo.Core.Tests\DojoMojo.Core.Tests.csproj'
if ([string]::IsNullOrWhiteSpace($ResultsDirectory)) {
    $ResultsDirectory = Join-Path $repositoryRoot 'artifacts\test-results'
}

$testArguments = @(
    'test', '--project', $testProject,
    '-c', $Configuration,
    '--verbosity', 'minimal',
    '--results-directory', $ResultsDirectory,
    '--minimum-expected-tests', '1',
    '--report-trx',
    '--report-trx-filename', 'DojoMojo.Core.Tests_net10.0_x64.trx',
    '--coverage',
    '--coverage-output', 'coverage.cobertura.xml',
    '--coverage-output-format', 'cobertura'
)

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
