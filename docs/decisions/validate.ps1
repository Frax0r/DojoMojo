$ErrorActionPreference = 'Stop'

$decisionRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$registerPath = Join-Path $decisionRoot 'REGISTER.md'
$recordsPath = Join-Path $decisionRoot 'records'
$allowedStatuses = @('Open', 'Exploring', 'Provisional', 'Accepted', 'Deferred', 'Rejected', 'Superseded')
$requiredHeadings = @(
    '## Question and context',
    '## Desired outcome',
    '## Alternatives and combinations',
    '## Evidence and assumptions',
    '## Decision and rationale',
    '## Consequences and trade-offs',
    '## Validation or playtest needed',
    '## Revisit trigger',
    '## Affected documents and downstream features'
)

$errors = New-Object System.Collections.Generic.List[string]
$records = @(Get-ChildItem -LiteralPath $recordsPath -File -Filter 'DD-*.md' | Sort-Object Name)
if ($records.Count -ne 14) {
    $errors.Add("Expected 14 decision records; found $($records.Count).")
}

$register = (Get-Content -LiteralPath $registerPath -Raw -Encoding utf8).Replace("`r`n", "`n").Replace("`r", "`n")
$exploringCount = 0

foreach ($record in $records) {
    if ($record.BaseName -notmatch '^DD-\d{3}$') {
        $errors.Add("Invalid decision filename: $($record.Name)")
        continue
    }

    $text = (Get-Content -LiteralPath $record.FullName -Raw -Encoding utf8).Replace("`r`n", "`n").Replace("`r", "`n")
    $statusMatch = [regex]::Match($text, '(?m)^- \*\*Status:\*\* (\w+)$')
    if (-not $statusMatch.Success) {
        $errors.Add("Missing status in $($record.Name).")
        continue
    }

    $status = $statusMatch.Groups[1].Value
    if ($allowedStatuses -notcontains $status) {
        $errors.Add("Invalid status '$status' in $($record.Name).")
    }
    if ($status -eq 'Exploring') { $exploringCount++ }

    foreach ($heading in $requiredHeadings) {
        if (-not $text.Contains($heading)) {
            $errors.Add("Missing '$heading' in $($record.Name).")
        }
    }

    $escapedId = [regex]::Escape($record.BaseName)
    $rowPattern = "(?m)^\| $escapedId \|.*\| $status \|.*\[$escapedId\]\(records/$escapedId\.md\) \|$"
    if (-not [regex]::IsMatch($register, $rowPattern)) {
        $errors.Add("Register row missing or status/link mismatch for $($record.BaseName).")
    }
}

if ($exploringCount -gt 1) {
    $errors.Add("At most one topic may be Exploring; found $exploringCount.")
}

if ($errors.Count -gt 0) {
    $errors | ForEach-Object { Write-Error $_ }
    exit 1
}

Write-Output "Decision validation passed: $($records.Count) records; $exploringCount Exploring."
