[CmdletBinding()]
param(
    [ValidateSet('Debug', 'Release')]
    [string]$Configuration = 'Release',
    [switch]$RequireLfsPointers
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$solutionPath = Join-Path $repositoryRoot 'DojoMojo.sln'
$sdkPolicy = Get-Content -LiteralPath (Join-Path $repositoryRoot 'global.json') -Raw | ConvertFrom-Json
$expectedSdk = [string]$sdkPolicy.sdk.version

function Invoke-CheckedPowerShellScript {
    param(
        [Parameter(Mandatory)][string]$Path,
        [AllowEmptyCollection()][string[]]$Arguments = @()
    )

    & powershell.exe -NoProfile -File $Path @Arguments
    if ($LASTEXITCODE -ne 0) {
        throw "Script '$Path' failed with exit code $LASTEXITCODE."
    }
}

$dotnetVersion = (& dotnet --version | Out-String).Trim()
if ($LASTEXITCODE -ne 0 -or $dotnetVersion -cne $expectedSdk) {
    throw "Expected .NET SDK $expectedSdk from global.json; found '$dotnetVersion'."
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
Invoke-CheckedPowerShellScript (Join-Path $PSScriptRoot 'test-repository-policy.ps1')
Invoke-CheckedPowerShellScript (Join-Path $PSScriptRoot 'check-repository-policy.ps1')
Invoke-CheckedPowerShellScript (Join-Path $PSScriptRoot 'test-asset-guards.ps1')
$assetArguments = @()
if ($RequireLfsPointers -or $env:GITHUB_ACTIONS -eq 'true') {
    $assetArguments += '-RequireLfsPointers'
}
Invoke-CheckedPowerShellScript (Join-Path $PSScriptRoot 'check-assets.ps1') $assetArguments
Invoke-CheckedPowerShellScript (Join-Path $PSScriptRoot 'test-docs-guard.ps1')
Invoke-CheckedPowerShellScript (Join-Path $PSScriptRoot 'check-docs.ps1')
Invoke-CheckedPowerShellScript (Join-Path $PSScriptRoot 'ci\test-build-diagnostics.ps1')
Invoke-CheckedPowerShellScript (Join-Path $PSScriptRoot 'check-architecture.ps1')
Invoke-CheckedPowerShellScript (Join-Path $repositoryRoot 'docs\decisions\validate.ps1')

& git -C $repositoryRoot diff --check
if ($LASTEXITCODE -ne 0) {
    throw "Git whitespace validation failed with exit code $LASTEXITCODE."
}

Write-Output "Code and repository verification passed with .NET $dotnetVersion ($Configuration)."
