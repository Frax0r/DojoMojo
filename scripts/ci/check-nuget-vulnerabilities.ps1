[CmdletBinding()]
param(
    [string]$SolutionPath,
    [string]$ReportPath
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$repositoryRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
if ([string]::IsNullOrWhiteSpace($SolutionPath)) {
    $SolutionPath = Join-Path $repositoryRoot 'DojoMojo.sln'
}

if (-not [string]::IsNullOrWhiteSpace($ReportPath)) {
    if (-not (Test-Path -LiteralPath $ReportPath -PathType Leaf)) {
        throw "NuGet vulnerability report not found: $ReportPath"
    }
    $reportText = Get-Content -LiteralPath $ReportPath -Raw
}
else {
    $reportOutput = @(& dotnet package list `
        --project $SolutionPath `
        --include-transitive `
        --vulnerable `
        --format json `
        --output-version 1 `
        --no-restore 2>&1)
    if ($LASTEXITCODE -ne 0) {
        throw "NuGet vulnerability command failed with exit code $LASTEXITCODE.`n$($reportOutput -join [Environment]::NewLine)"
    }
    $reportText = $reportOutput -join [Environment]::NewLine
}

try {
    $report = $reportText | ConvertFrom-Json
}
catch {
    throw "NuGet vulnerability output is not valid JSON: $($_.Exception.Message)"
}

if ([int]$report.version -ne 1) {
    throw "Unsupported NuGet vulnerability JSON version '$($report.version)'."
}
if ($null -eq $report.projects -or @($report.projects).Count -eq 0) {
    throw 'NuGet vulnerability report contains no projects; refusing a vacuous pass.'
}
if ($null -eq $report.sources -or @($report.sources).Count -eq 0) {
    throw 'NuGet vulnerability report contains no advisory sources; refusing a vacuous pass.'
}

$vulnerabilities = [System.Collections.Generic.List[object]]::new()
function Find-Vulnerabilities {
    param([AllowNull()]$Node)

    if ($null -eq $Node -or $Node -is [string]) {
        return
    }
    if ($Node -is [System.Collections.IEnumerable] -and $Node -isnot [pscustomobject]) {
        foreach ($item in $Node) {
            Find-Vulnerabilities -Node $item
        }
        return
    }

    foreach ($property in $Node.PSObject.Properties) {
        if ($property.Name -ieq 'vulnerabilities') {
            if ($null -eq $property.Value -or $property.Value -is [string]) {
                throw 'NuGet vulnerability report contains a malformed vulnerabilities field.'
            }
            foreach ($vulnerability in @($property.Value)) {
                if ($null -ne $vulnerability) {
                    $vulnerabilities.Add($vulnerability)
                }
            }
        }
        else {
            Find-Vulnerabilities -Node $property.Value
        }
    }
}

Find-Vulnerabilities -Node $report
if ($vulnerabilities.Count -gt 0) {
    $summaries = @($vulnerabilities | ForEach-Object {
        $severity = if ($_.severity) { $_.severity } else { 'unknown severity' }
        $url = if ($_.advisoryurl) { $_.advisoryurl } elseif ($_.advisoryUrl) { $_.advisoryUrl } else { 'no advisory URL' }
        "$severity - $url"
    })
    throw "NuGet vulnerabilities found ($($vulnerabilities.Count)):`n$($summaries -join [Environment]::NewLine)"
}

Write-Output "NuGet vulnerability scan passed: $(@($report.projects).Count) project(s), no findings."
