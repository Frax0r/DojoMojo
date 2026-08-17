[CmdletBinding()]
param(
    [string]$RepositoryRoot,
    [string]$WorkflowStateRoot,
    [switch]$SkipExternalChecks
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

if ([string]::IsNullOrWhiteSpace($RepositoryRoot)) {
    $RepositoryRoot = Split-Path -Parent $PSScriptRoot
}
$RepositoryRoot = [IO.Path]::GetFullPath($RepositoryRoot)

if ([string]::IsNullOrWhiteSpace($WorkflowStateRoot)) {
    $WorkflowStateRoot = Join-Path $RepositoryRoot 'docs\sdlc\features'
}
$WorkflowStateRoot = [IO.Path]::GetFullPath($WorkflowStateRoot)

if (-not (Test-Path -LiteralPath $WorkflowStateRoot -PathType Container)) {
    throw "Workflow-state root not found: $WorkflowStateRoot"
}

$allowedGates = @(
    'Intake', 'Refine', 'Assess/Route', 'Plan', 'Create', 'Review', 'Validate',
    'Evaluate', 'Integrate', 'Learn'
)
$stateFiles = @(Get-ChildItem -LiteralPath $WorkflowStateRoot -Recurse -File -Filter 'workflow-state.json')
if ($stateFiles.Count -eq 0) {
    throw "No workflow-state.json files found under $WorkflowStateRoot."
}

foreach ($stateFile in $stateFiles) {
    try {
        $state = Get-Content -LiteralPath $stateFile.FullName -Raw | ConvertFrom-Json
    }
    catch {
        throw "Workflow state is not valid JSON: $($stateFile.FullName). $($_.Exception.Message)"
    }

    foreach ($requiredProperty in @('slug', 'stage', 'status', 'next_action', 'artifacts')) {
        if ($null -eq $state.PSObject.Properties[$requiredProperty]) {
            throw "Workflow state '$($stateFile.FullName)' lacks '$requiredProperty'."
        }
    }

    $schemaVersion = if ($null -eq $state.PSObject.Properties['schema_version']) {
        1
    }
    else {
        [int]$state.schema_version
    }
    if ($schemaVersion -notin @(1, 2)) {
        throw "Workflow state '$($stateFile.FullName)' uses unsupported schema version '$schemaVersion'."
    }
    if ($schemaVersion -eq 2) {
        foreach ($requiredProperty in @('routing_authority', 'current_gate', 'gate_status')) {
            if ($null -eq $state.PSObject.Properties[$requiredProperty]) {
                throw "Workflow state '$($stateFile.FullName)' lacks '$requiredProperty'."
            }
        }
        if ([string]$state.routing_authority -cne 'current_gate') {
            throw "Workflow state '$($stateFile.FullName)' must route through current_gate."
        }
        if ([string]$state.current_gate -notin $allowedGates) {
            throw "Workflow state '$($stateFile.FullName)' has unknown gate '$($state.current_gate)'."
        }
    }
    if ([string]::IsNullOrWhiteSpace([string]$state.next_action)) {
        throw "Workflow state '$($stateFile.FullName)' has an empty next_action."
    }

    foreach ($artifactProperty in $state.artifacts.PSObject.Properties) {
        $relativePath = [string]$artifactProperty.Value
        if ([string]::IsNullOrWhiteSpace($relativePath)) {
            throw "Workflow state '$($stateFile.FullName)' has an empty artifact '$($artifactProperty.Name)'."
        }

        $artifactPath = [IO.Path]::GetFullPath((Join-Path $RepositoryRoot $relativePath))
        $rootPrefix = $RepositoryRoot.TrimEnd('\', '/') + [IO.Path]::DirectorySeparatorChar
        if (-not $artifactPath.StartsWith($rootPrefix, [StringComparison]::OrdinalIgnoreCase)) {
            throw "Workflow artifact escapes the repository root: $relativePath"
        }
        if (-not (Test-Path -LiteralPath $artifactPath -PathType Leaf)) {
            throw "Workflow artifact does not exist: $relativePath"
        }
    }
}

if (-not $SkipExternalChecks) {
    & powershell.exe -NoProfile -File (Join-Path $RepositoryRoot 'docs\decisions\validate.ps1')
    if ($LASTEXITCODE -ne 0) {
        throw "Decision validation failed with exit code $LASTEXITCODE."
    }

    & git -C $RepositoryRoot diff --check
    if ($LASTEXITCODE -ne 0) {
        throw "Git whitespace validation failed with exit code $LASTEXITCODE."
    }
}

Write-Output "Documentation consistency passed: $($stateFiles.Count) workflow state file(s)."
