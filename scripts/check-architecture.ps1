[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$repositoryRoot = Split-Path -Parent $PSScriptRoot

function Resolve-RepositoryPath {
    param([Parameter(Mandatory)][string]$RelativePath)

    return [IO.Path]::GetFullPath((Join-Path $repositoryRoot $RelativePath))
}

function Assert-FileExists {
    param([Parameter(Mandatory)][string]$RelativePath)

    $path = Resolve-RepositoryPath $RelativePath
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "Expected foundation file is missing: $RelativePath"
    }
}

function Get-ProjectReferences {
    param([Parameter(Mandatory)][string]$RelativeProjectPath)

    $projectPath = Resolve-RepositoryPath $RelativeProjectPath
    [xml]$project = Get-Content -LiteralPath $projectPath -Raw
    $projectDirectory = Split-Path -Parent $projectPath

    return @($project.SelectNodes('/Project/ItemGroup/ProjectReference') | ForEach-Object {
        [IO.Path]::GetFullPath((Join-Path $projectDirectory $_.Include))
    })
}

function Assert-ReferencesExactly {
    param(
        [Parameter(Mandatory)][string]$Project,
        [Parameter(Mandatory)][AllowEmptyCollection()][string[]]$Expected
    )

    $actual = @(Get-ProjectReferences $Project | Sort-Object)
    $resolvedExpected = @($Expected | ForEach-Object { Resolve-RepositoryPath $_ } | Sort-Object)

    if (($actual.Count -ne $resolvedExpected.Count) -or
        (($actual -join [Environment]::NewLine) -ne ($resolvedExpected -join [Environment]::NewLine))) {
        throw "Unexpected project-reference direction in $Project."
    }
}

$expectedFiles = @(
    'DojoMojo.sln',
    'game\DojoMojo.Game\project.godot',
    'game\DojoMojo.Game\DojoMojo.Game.csproj',
    'game\DojoMojo.Game\FoundationSmoke.cs',
    'game\DojoMojo.Game\FoundationSmoke.cs.uid',
    'game\DojoMojo.Game\FoundationSmoke.tscn',
    'src\DojoMojo.Core\DojoMojo.Core.csproj',
    'src\DojoMojo.Core\Identity\EntityId.cs',
    'src\DojoMojo.Core\Time\ITimeSource.cs',
    'src\DojoMojo.Core\Randomness\IRandomSource.cs',
    'src\DojoMojo.Core\Persistence\SaveEnvelope.cs',
    'tests\DojoMojo.Core.Tests\DojoMojo.Core.Tests.csproj',
    'tests\DojoMojo.Core.Tests\MSTestSettings.cs',
    'tests\DojoMojo.Core.Tests\Identity\EntityIdTests.cs',
    'tests\DojoMojo.Core.Tests\Time\TimeSourceTests.cs',
    'tests\DojoMojo.Core.Tests\Randomness\RandomSourceTests.cs',
    'tests\DojoMojo.Core.Tests\Persistence\SaveEnvelopeTests.cs',
    'tests\DojoMojo.Core.Tests\Architecture\CoreDependencyTests.cs',
    'scripts\check-architecture.ps1'
)

$expectedFiles | ForEach-Object { Assert-FileExists $_ }

Assert-ReferencesExactly 'src\DojoMojo.Core\DojoMojo.Core.csproj' @()
Assert-ReferencesExactly 'game\DojoMojo.Game\DojoMojo.Game.csproj' @(
    'src\DojoMojo.Core\DojoMojo.Core.csproj'
)
Assert-ReferencesExactly 'tests\DojoMojo.Core.Tests\DojoMojo.Core.Tests.csproj' @(
    'src\DojoMojo.Core\DojoMojo.Core.csproj'
)

$coreProjectPath = Resolve-RepositoryPath 'src\DojoMojo.Core\DojoMojo.Core.csproj'
$coreProjectText = Get-Content -LiteralPath $coreProjectPath -Raw
if ($coreProjectText -match '(?i)Godot|PackageReference') {
    throw 'Core project must not reference Godot or NuGet packages.'
}

$coreRoot = Resolve-RepositoryPath 'src\DojoMojo.Core'
$scopeRoots = @(
    $coreRoot,
    (Resolve-RepositoryPath 'game\DojoMojo.Game'),
    (Resolve-RepositoryPath 'tests\DojoMojo.Core.Tests')
)
$scopeSources = @($scopeRoots | ForEach-Object {
    Get-ChildItem -LiteralPath $_ -Recurse -File -Filter '*.cs'
} | Where-Object { $_.FullName -notmatch '[\\/](\.godot|bin|obj)[\\/]' })

$prohibitedTypeNames = @(
    'Character', 'Dojo', 'Technique', 'Tournament', 'GameClock', 'IDomainEvent',
    'EventBus', 'Calendar', 'Economy', 'Combat', 'Progression', 'Relationship',
    'Content'
)
$typeDeclarationPattern =
    '\b(?:(?:class|struct|interface|enum)\s+|record\s+(?:(?:class|struct)\s+)?)(?<Name>[A-Za-z_][A-Za-z0-9_]*)'

function Test-IsProhibitedTypeName {
    param([Parameter(Mandatory)][string]$Name)

    if ($Name -in $prohibitedTypeNames) {
        return $true
    }

    return $Name.Length -gt 1 -and
        $Name.StartsWith('I', [StringComparison]::Ordinal) -and
        $Name.Substring(1) -in $prohibitedTypeNames
}

foreach ($source in $scopeSources) {
    $sourceText = Get-Content -LiteralPath $source.FullName -Raw
    $isCoreSource = $source.FullName.StartsWith(
        $coreRoot + [IO.Path]::DirectorySeparatorChar,
        [StringComparison]::OrdinalIgnoreCase)

    if ($isCoreSource -and $sourceText -match '(?m)^\s*using\s+Godot\s*;') {
        throw "Core source imports Godot: $($source.FullName)"
    }

    $declaredNames = @([Regex]::Matches($sourceText, $typeDeclarationPattern) |
        ForEach-Object { $_.Groups['Name'].Value })
    $hasProhibitedDeclaration = @($declaredNames | Where-Object {
        Test-IsProhibitedTypeName $_
    }).Count -ne 0

    if ((Test-IsProhibitedTypeName $source.BaseName) -or $hasProhibitedDeclaration) {
        throw "Prohibited production domain type found: $($source.FullName)"
    }
}

$ignoredPaths = @(
    '.godot',
    '.tools',
    'game\DojoMojo.Game\.godot',
    'game\DojoMojo.Game\bin',
    'game\DojoMojo.Game\obj',
    'src\DojoMojo.Core\bin',
    'src\DojoMojo.Core\obj',
    'tests\DojoMojo.Core.Tests\bin',
    'tests\DojoMojo.Core.Tests\obj',
    'tests\DojoMojo.Core.Tests\TestResults'
)

foreach ($relativePath in $ignoredPaths) {
    $tracked = @(& git -C $repositoryRoot ls-files -- $relativePath)
    if ($LASTEXITCODE -ne 0) {
        throw "git ls-files failed while checking $relativePath"
    }
    if ($tracked.Count -ne 0) {
        throw "Generated path must not be tracked: $relativePath"
    }

    $ignoreProbe = Join-Path $relativePath '.architecture-check.probe'
    & git -C $repositoryRoot check-ignore -q $ignoreProbe
    if ($LASTEXITCODE -ne 0) {
        throw "Generated path is not ignored: $relativePath"
    }
}

$visiblePaths = @(
    'docs\standards\ENGINEERING-PRINCIPLES.md',
    'game\DojoMojo.Game\project.godot',
    'game\DojoMojo.Game\FoundationSmoke.tscn',
    'game\DojoMojo.Game\FoundationSmoke.cs',
    'game\DojoMojo.Game\FoundationSmoke.cs.uid',
    'src\DojoMojo.Core\DojoMojo.Core.csproj'
)

foreach ($relativePath in $visiblePaths) {
    & git -C $repositoryRoot check-ignore -q $relativePath
    if ($LASTEXITCODE -eq 0) {
        throw "Required source is incorrectly ignored: $relativePath"
    }
    if ($LASTEXITCODE -ne 1) {
        throw "git check-ignore failed while checking visible source: $relativePath"
    }
}

Write-Output 'Architecture validation passed.'
exit 0
