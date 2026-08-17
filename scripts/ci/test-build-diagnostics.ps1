[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$scriptPath = Join-Path $PSScriptRoot 'write-build-diagnostics.ps1'
$fixtureRoot = Join-Path ([IO.Path]::GetTempPath()) ("dojo-build-diagnostics-" + [Guid]::NewGuid().ToString('N'))
$validSha = '0123456789abcdef0123456789abcdef01234567'

try {
    New-Item -ItemType Directory -Path $fixtureRoot | Out-Null
    $outputPath = Join-Path $fixtureRoot 'diagnostics.txt'
    & powershell.exe -NoProfile -File $scriptPath `
        -OutputPath $outputPath `
        -ExpectedSha $validSha `
        -ActualShaOverride $validSha | Out-Null
    if ($LASTEXITCODE -ne 0 -or -not (Test-Path -LiteralPath $outputPath -PathType Leaf)) {
        throw 'Matching-SHA diagnostics fixture failed.'
    }

    $previousPreference = $ErrorActionPreference
    try {
        $ErrorActionPreference = 'Continue'
        $failure = @(& powershell.exe -NoProfile -File $scriptPath `
            -OutputPath (Join-Path $fixtureRoot 'wrong.txt') `
            -ExpectedSha $validSha `
            -ActualShaOverride 'ffffffffffffffffffffffffffffffffffffffff' 2>&1)
        $failureExitCode = $LASTEXITCODE
    }
    finally {
        $ErrorActionPreference = $previousPreference
    }

    if ($failureExitCode -eq 0 -or ($failure -join [Environment]::NewLine) -notmatch 'does not match expected SHA') {
        throw 'Mismatched-SHA diagnostics fixture did not fail for the expected reason.'
    }
}
finally {
    if (Test-Path -LiteralPath $fixtureRoot) {
        Remove-Item -LiteralPath $fixtureRoot -Recurse -Force
    }
}

Write-Output 'Build diagnostics tests passed: 1 positive and 1 negative control.'
exit 0
