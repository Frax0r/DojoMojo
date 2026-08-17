[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$guardPath = Join-Path $PSScriptRoot 'check-repository-policy.ps1'
$fixtureRoot = Join-Path ([IO.Path]::GetTempPath()) ("dojo-repository-policy-" + [Guid]::NewGuid().ToString('N'))

function New-SolutionFixture {
    param(
        [Parameter(Mandatory)][string]$Path,
        [string]$Replacement
    )

    $guid = '{58449801-3A02-40AF-B934-0A3FE129E994}'
    $lines = @(
        'Microsoft Visual Studio Solution File, Format Version 12.00',
        "Project(`"{FAE04EC0-301F-11D3-BF4B-00C04F79EFBC}`") = `"DojoMojo.Game`", `"game\DojoMojo.Game\DojoMojo.Game.csproj`", `"$guid`"",
        'EndProject',
        'Global',
        "    $guid.Release|Any CPU.ActiveCfg = Release|Any CPU",
        "    $guid.Release|Any CPU.Build.0 = Release|Any CPU",
        "    $guid.Release|x64.ActiveCfg = Release|x64",
        "    $guid.Release|x64.Build.0 = Release|x64",
        "    $guid.Release|x86.ActiveCfg = Release|x86",
        "    $guid.Release|x86.Build.0 = Release|x86",
        'EndGlobal'
    )

    $content = $lines -join "`n"
    if (-not [string]::IsNullOrWhiteSpace($Replacement)) {
        $content = $content.Replace(
            "$guid.Release|x64.ActiveCfg = Release|x64",
            "$guid.Release|x64.ActiveCfg = $Replacement")
    }

    Set-Content -LiteralPath $Path -Value $content -Encoding utf8
}

function Invoke-Guard {
    param([Parameter(Mandatory)][string]$FixturePath)

    $previousPreference = $ErrorActionPreference
    try {
        $ErrorActionPreference = 'Continue'
        $output = @(& powershell.exe -NoProfile -File $guardPath -SolutionPath $FixturePath 2>&1)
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
    New-Item -ItemType Directory -Path $fixtureRoot | Out-Null

    $validPath = Join-Path $fixtureRoot 'valid.sln'
    New-SolutionFixture -Path $validPath
    $valid = Invoke-Guard -FixturePath $validPath
    if ($valid.ExitCode -ne 0) {
        throw "Valid Release fixture failed:`n$($valid.Output)"
    }

    $debugPath = Join-Path $fixtureRoot 'debug-mapping.sln'
    New-SolutionFixture -Path $debugPath -Replacement 'Debug|x64'
    $debug = Invoke-Guard -FixturePath $debugPath
    if ($debug.ExitCode -eq 0 -or $debug.Output -notmatch 'selects.+Debug\|x64') {
        throw 'Debug-mapped Release fixture did not fail for the expected reason.'
    }

    $missingPath = Join-Path $fixtureRoot 'missing-mapping.sln'
    New-SolutionFixture -Path $missingPath
    $missingContent = Get-Content -LiteralPath $missingPath -Raw
    $missingContent = [Regex]::Replace(
        $missingContent,
        '(?m)^\s*\{58449801-3A02-40AF-B934-0A3FE129E994\}\.Release\|x86\.Build\.0\s*=\s*Release\|x86\s*(?:\r?\n)?',
        '')
    Set-Content -LiteralPath $missingPath -Value $missingContent -Encoding utf8
    $missing = Invoke-Guard -FixturePath $missingPath
    if ($missing.ExitCode -eq 0 -or $missing.Output -notmatch 'Expected exactly one') {
        throw 'Missing Release mapping fixture did not fail for the expected reason.'
    }
}
finally {
    if (Test-Path -LiteralPath $fixtureRoot) {
        Remove-Item -LiteralPath $fixtureRoot -Recurse -Force
    }
}

Write-Output 'Repository policy guard tests passed: 1 positive and 2 negative controls.'
exit 0
