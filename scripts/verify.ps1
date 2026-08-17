[CmdletBinding()]
param(
    [ValidateSet('Debug', 'Release')]
    [string]$Configuration = 'Release',
    [switch]$InstallGodot,
    [switch]$RequireLfsPointers
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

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

$codeArguments = @('-Configuration', $Configuration)
if ($RequireLfsPointers) {
    $codeArguments += '-RequireLfsPointers'
}
Invoke-CheckedPowerShellScript (Join-Path $PSScriptRoot 'verify-code.ps1') $codeArguments

$godotArguments = @()
if ($InstallGodot) {
    $godotArguments += '-Install'
}
Invoke-CheckedPowerShellScript (Join-Path $PSScriptRoot 'verify-godot.ps1') $godotArguments

Write-Output "Full repository verification passed ($Configuration)."
