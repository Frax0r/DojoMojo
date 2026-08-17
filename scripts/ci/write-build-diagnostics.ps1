[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$OutputPath,
    [string]$GodotPath,
    [string]$ExpectedSha = $env:GITHUB_SHA,
    [string]$ActualShaOverride
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$repositoryRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$actualSha = if ([string]::IsNullOrWhiteSpace($ActualShaOverride)) {
    (& git -C $repositoryRoot rev-parse HEAD | Out-String).Trim()
}
else {
    $ActualShaOverride.Trim()
}
if ([string]::IsNullOrWhiteSpace($actualSha)) {
    throw 'Could not resolve the checked-out Git commit.'
}

if ($env:GITHUB_ACTIONS -eq 'true' -and [string]::IsNullOrWhiteSpace($ExpectedSha)) {
    throw 'GITHUB_SHA is required in GitHub Actions.'
}
if (-not [string]::IsNullOrWhiteSpace($ExpectedSha) -and $actualSha -cne $ExpectedSha.Trim()) {
    throw "Checked-out SHA '$actualSha' does not match expected SHA '$ExpectedSha'."
}

$dotnetVersion = (& dotnet --version | Out-String).Trim()
if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($dotnetVersion)) {
    throw 'Could not resolve the .NET SDK version.'
}

$lines = @(
    "commit_sha=$actualSha",
    "github_run_id=$($env:GITHUB_RUN_ID)",
    "github_run_attempt=$($env:GITHUB_RUN_ATTEMPT)",
    "github_ref=$($env:GITHUB_REF)",
    "github_ref_name=$($env:GITHUB_REF_NAME)",
    "dotnet_sdk=$dotnetVersion"
)

if (-not [string]::IsNullOrWhiteSpace($GodotPath)) {
    $godotVersion = (& $GodotPath --version | Out-String).Trim()
    if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($godotVersion)) {
        throw 'Could not resolve the Godot version.'
    }
    $lines += "godot=$godotVersion"
}

$outputDirectory = Split-Path -Parent $OutputPath
if (-not [string]::IsNullOrWhiteSpace($outputDirectory)) {
    New-Item -ItemType Directory -Path $outputDirectory -Force | Out-Null
}
$lines | Set-Content -LiteralPath $OutputPath -Encoding utf8
$lines | ForEach-Object { Write-Output $_ }
