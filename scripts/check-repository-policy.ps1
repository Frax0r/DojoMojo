[CmdletBinding()]
param(
    [string]$SolutionPath
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

if ([string]::IsNullOrWhiteSpace($SolutionPath)) {
    $repositoryRoot = Split-Path -Parent $PSScriptRoot
    $SolutionPath = Join-Path $repositoryRoot 'DojoMojo.sln'
}

if (-not (Test-Path -LiteralPath $SolutionPath -PathType Leaf)) {
    throw "Solution file not found: $SolutionPath"
}

$solution = (Get-Content -LiteralPath $SolutionPath -Raw).Replace("`r`n", "`n")
$projectMatch = [Regex]::Match(
    $solution,
    '(?m)^Project\("[^"]+"\) = "DojoMojo\.Game", "[^"]+", "(?<Guid>\{[A-Fa-f0-9-]+\})"$')

if (-not $projectMatch.Success) {
    throw 'DojoMojo.Game project entry is missing or malformed.'
}

$projectGuid = [Regex]::Escape($projectMatch.Groups['Guid'].Value)
$platforms = @('Any CPU', 'x64', 'x86')
$mappingKinds = @('ActiveCfg', 'Build.0')

foreach ($platform in $platforms) {
    $escapedPlatform = [Regex]::Escape($platform)
    foreach ($mappingKind in $mappingKinds) {
        $escapedKind = [Regex]::Escape($mappingKind)
        $pattern = "(?m)^\s*$projectGuid\.Release\|$escapedPlatform\.$escapedKind\s*=\s*(?<Value>[^`n]+?)\s*$"
        $matches = [Regex]::Matches($solution, $pattern)

        if ($matches.Count -ne 1) {
            throw "Expected exactly one Game Release|$platform $mappingKind mapping; found $($matches.Count)."
        }

        $expected = "Release|$platform"
        $actual = $matches[0].Groups['Value'].Value.Trim()
        if ($actual -cne $expected) {
            throw "Game Release|$platform $mappingKind selects '$actual'; expected '$expected'."
        }
    }
}

Write-Output 'Repository policy validation passed: all Game Release mappings select and build Release.'
