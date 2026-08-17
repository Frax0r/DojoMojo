[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$guardPath = Join-Path $PSScriptRoot 'check-assets.ps1'
$fixtureRoot = Join-Path ([IO.Path]::GetTempPath()) ("dojo-asset-policy-" + [Guid]::NewGuid().ToString('N'))

function Write-Fixture {
    param(
        [Parameter(Mandatory)][string]$Path,
        [Parameter(Mandatory)][bool]$LfsIntegrity,
        [Parameter(Mandatory)][AllowEmptyCollection()][object[]]$Files,
        [Parameter(Mandatory)][AllowEmptyCollection()][object[]]$Probes
    )

    [pscustomobject]@{
        lfsIntegrity = $LfsIntegrity
        files = $Files
        attributeProbes = $Probes
    } | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath $Path -Encoding utf8
}

function Invoke-Guard {
    param(
        [Parameter(Mandatory)][string]$Path,
        [switch]$RequireLfsPointers
    )

    $previousPreference = $ErrorActionPreference
    try {
        $ErrorActionPreference = 'Continue'
        $arguments = @('-NoProfile', '-File', $guardPath, '-FixturePath', $Path)
        if ($RequireLfsPointers) {
            $arguments += '-RequireLfsPointers'
        }
        $output = @(& powershell.exe @arguments 2>&1)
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

function Assert-FailsWith {
    param(
        [Parameter(Mandatory)][string]$Path,
        [Parameter(Mandatory)][string]$Pattern
    )

    $result = Invoke-Guard -Path $Path
    if ($result.ExitCode -eq 0 -or $result.Output -notmatch $Pattern) {
        throw "Fixture '$Path' did not fail with '$Pattern'. Output:`n$($result.Output)"
    }
}

try {
    New-Item -ItemType Directory -Path $fixtureRoot | Out-Null
    $validFiles = @(
        [pscustomobject]@{ path = 'assets/source/portrait.psd'; sizeBytes = 8MB; filter = 'lfs'; indexPointer = $true },
        [pscustomobject]@{ path = 'docs/design/readme.md'; sizeBytes = 1024; filter = 'unspecified'; indexPointer = $false }
    )
    $validProbes = @(
        [pscustomobject]@{ path = 'assets/source/probe.png'; filter = 'lfs' },
        [pscustomobject]@{ path = 'game/DojoMojo.Game/probe.tscn'; filter = 'unspecified' }
    )

    $validPath = Join-Path $fixtureRoot 'valid.json'
    Write-Fixture $validPath $true $validFiles $validProbes
    $valid = Invoke-Guard $validPath
    if ($valid.ExitCode -ne 0) {
        throw "Valid asset fixture failed:`n$($valid.Output)"
    }

    $generatedPath = Join-Path $fixtureRoot 'generated.json'
    Write-Fixture $generatedPath $true @(
        [pscustomobject]@{ path = 'exports/windows/DojoMojo.pck'; sizeBytes = 1; filter = 'unspecified' }
    ) $validProbes
    Assert-FailsWith $generatedPath 'must not be tracked'

    $oversizedPath = Join-Path $fixtureRoot 'oversized.json'
    Write-Fixture $oversizedPath $true @(
        [pscustomobject]@{ path = 'assets/source/portrait.psd'; sizeBytes = 6MB; filter = 'unspecified' }
    ) @()
    Assert-FailsWith $oversizedPath 'exceeds 5 MiB without Git LFS'

    $attributePath = Join-Path $fixtureRoot 'wrong-attribute.json'
    Write-Fixture $attributePath $true @() @(
        [pscustomobject]@{ path = 'assets/source/probe.png'; filter = 'unspecified' }
    )
    Assert-FailsWith $attributePath 'Expected Git LFS filter'

    $missingObjectPath = Join-Path $fixtureRoot 'missing-object.json'
    Write-Fixture $missingObjectPath $false @() $validProbes
    Assert-FailsWith $missingObjectPath 'LFS integrity check failed'

    $ordinaryIndexPath = Join-Path $fixtureRoot 'ordinary-index-blob.json'
    Write-Fixture $ordinaryIndexPath $true @(
        [pscustomobject]@{ path = 'assets/source/portrait.psd'; sizeBytes = 6MB; filter = 'lfs'; indexPointer = $false }
    ) $validProbes
    $ordinaryIndex = Invoke-Guard -Path $ordinaryIndexPath -RequireLfsPointers
    if ($ordinaryIndex.ExitCode -eq 0 -or $ordinaryIndex.Output -notmatch 'not an indexed Git LFS pointer') {
        throw 'Ordinary indexed blob at an LFS path did not fail strict pointer validation.'
    }
}
finally {
    if (Test-Path -LiteralPath $fixtureRoot) {
        Remove-Item -LiteralPath $fixtureRoot -Recurse -Force
    }
}

Write-Output 'Asset guard tests passed: 1 positive and 5 negative controls.'
exit 0
