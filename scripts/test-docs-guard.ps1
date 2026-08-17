[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$guardPath = Join-Path $PSScriptRoot 'check-docs.ps1'
$fixtureRoot = Join-Path ([IO.Path]::GetTempPath()) ("dojo-docs-policy-" + [Guid]::NewGuid().ToString('N'))
$stateRoot = Join-Path $fixtureRoot 'docs\sdlc\features\fixture'

function Write-State {
    param(
        [Parameter(Mandatory)][string]$Gate,
        [Parameter(Mandatory)][string]$ArtifactPath
    )

    [pscustomobject]@{
        schema_version = 2
        routing_authority = 'current_gate'
        slug = 'fixture'
        stage = 'implementation'
        status = 'in_progress'
        current_gate = $Gate
        gate_status = 'IN_PROGRESS'
        next_action = 'Run the next bounded check.'
        artifacts = [pscustomobject]@{ requirement = $ArtifactPath }
    } | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $stateRoot 'workflow-state.json') -Encoding utf8
}

function Invoke-Guard {
    $previousPreference = $ErrorActionPreference
    try {
        $ErrorActionPreference = 'Continue'
        $output = @(& powershell.exe -NoProfile -File $guardPath `
            -RepositoryRoot $fixtureRoot `
            -WorkflowStateRoot $stateRoot `
            -SkipExternalChecks 2>&1)
        $exitCode = $LASTEXITCODE
        return [pscustomobject]@{
            ExitCode = $exitCode
            Output = ($output -join [Environment]::NewLine)
        }
    }
    finally {
        $ErrorActionPreference = $previousPreference
    }
}

try {
    New-Item -ItemType Directory -Path $stateRoot -Force | Out-Null
    $artifactDirectory = Join-Path $fixtureRoot 'docs\fixture'
    New-Item -ItemType Directory -Path $artifactDirectory -Force | Out-Null
    Set-Content -LiteralPath (Join-Path $artifactDirectory 'requirement.md') -Value '# Fixture' -Encoding utf8

    Write-State -Gate 'Create' -ArtifactPath 'docs/fixture/requirement.md'
    $valid = Invoke-Guard
    if ($valid.ExitCode -ne 0) {
        throw "Valid documentation fixture failed:`n$($valid.Output)"
    }

    Write-State -Gate 'Invent' -ArtifactPath 'docs/fixture/requirement.md'
    $unknownGate = Invoke-Guard
    if ($unknownGate.ExitCode -eq 0 -or $unknownGate.Output -notmatch 'unknown gate') {
        throw 'Unknown-gate fixture did not fail for the expected reason.'
    }

    Write-State -Gate 'Create' -ArtifactPath 'docs/fixture/missing.md'
    $missingArtifact = Invoke-Guard
    if ($missingArtifact.ExitCode -eq 0 -or $missingArtifact.Output -notmatch 'does not exist') {
        throw 'Missing-artifact fixture did not fail for the expected reason.'
    }
}
finally {
    if (Test-Path -LiteralPath $fixtureRoot) {
        Remove-Item -LiteralPath $fixtureRoot -Recurse -Force
    }
}

Write-Output 'Documentation guard tests passed: 1 positive and 2 negative controls.'
exit 0
