[CmdletBinding()]
param(
    [string]$RepositoryRoot,
    [string]$FixturePath,
    [switch]$RequireLfsPointers
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$maximumOrdinaryGitBytes = 5MB
$lfsExtensions = @(
    '.png', '.jpg', '.jpeg', '.webp', '.gif', '.aseprite', '.psd', '.kra',
    '.clip', '.xcf', '.blend', '.fbx', '.glb', '.wav', '.flac', '.ogg',
    '.mp3', '.ttf', '.otf', '.mp4', '.webm', '.res', '.scn'
)
$textExtensions = @(
    '.cs', '.csproj', '.props', '.targets', '.sln', '.godot', '.tscn',
    '.tres', '.gdshader', '.json', '.md', '.ps1', '.yml', '.yaml', '.svg'
)
$generatedPathPattern =
    '(?i)(^|/)(?:\.godot|bin|obj|TestResults|artifacts|builds|dist|exports)(?:/|$)|\.pck$|\.trx$|\.coverage(?:xml)?$|\.cobertura\.xml$'

function Assert-AssetInventory {
    param(
        [Parameter(Mandatory)][pscustomobject]$Inventory,
        [switch]$RequirePointers
    )

    if ($null -eq $Inventory.files -or $null -eq $Inventory.attributeProbes) {
        throw 'Asset inventory must contain files and attributeProbes arrays.'
    }
    if ($Inventory.lfsIntegrity -ne $true) {
        throw 'Git LFS integrity check failed or required LFS objects are missing.'
    }

    foreach ($file in @($Inventory.files)) {
        $path = ([string]$file.path).Replace('\', '/')
        if ([string]::IsNullOrWhiteSpace($path)) {
            throw 'Tracked asset inventory contains an empty path.'
        }
        if ($path -match $generatedPathPattern) {
            throw "Generated or exported artifact must not be tracked: $path"
        }
        if ([long]$file.sizeBytes -gt $maximumOrdinaryGitBytes -and
            [string]$file.filter -cne 'lfs') {
            throw "Tracked file exceeds 5 MiB without Git LFS: $path"
        }
        if ($RequirePointers -and [string]$file.filter -eq 'lfs' -and
            $file.indexPointer -ne $true) {
            throw "Tracked LFS path is not an indexed Git LFS pointer: $path"
        }
    }

    foreach ($probe in @($Inventory.attributeProbes)) {
        $path = ([string]$probe.path).Replace('\', '/')
        $extension = [IO.Path]::GetExtension($path).ToLowerInvariant()
        $filter = [string]$probe.filter

        if ($extension -in $lfsExtensions -and $filter -cne 'lfs') {
            throw "Expected Git LFS filter for '$path'; found '$filter'."
        }
        if ($extension -in $textExtensions -and $filter -eq 'lfs') {
            throw "Mergeable text source must not use Git LFS: $path"
        }
    }
}

if (-not [string]::IsNullOrWhiteSpace($FixturePath)) {
    if (-not (Test-Path -LiteralPath $FixturePath -PathType Leaf)) {
        throw "Asset-policy fixture not found: $FixturePath"
    }
    $fixture = Get-Content -LiteralPath $FixturePath -Raw | ConvertFrom-Json
    Assert-AssetInventory -Inventory $fixture -RequirePointers:$RequireLfsPointers
    Write-Output 'Asset policy fixture passed.'
    return
}

if ([string]::IsNullOrWhiteSpace($RepositoryRoot)) {
    $RepositoryRoot = Split-Path -Parent $PSScriptRoot
}
$RepositoryRoot = [IO.Path]::GetFullPath($RepositoryRoot)

& git -C $RepositoryRoot lfs version | Out-Null
if ($LASTEXITCODE -ne 0) {
    throw 'Git LFS is required but is not available.'
}

$trackedPaths = @(& git -C $RepositoryRoot ls-files)
if ($LASTEXITCODE -ne 0) {
    throw 'git ls-files failed while building the asset inventory.'
}

$files = foreach ($relativePath in $trackedPaths) {
    $absolutePath = Join-Path $RepositoryRoot $relativePath
    if (-not (Test-Path -LiteralPath $absolutePath -PathType Leaf)) {
        continue
    }

    $attribute = (& git -C $RepositoryRoot check-attr filter -- $relativePath | Out-String).Trim()
    if ($LASTEXITCODE -ne 0) {
        throw "git check-attr failed for '$relativePath'."
    }
    $filter = ($attribute -split ':', 3)[2].Trim()
    $indexPointer = $false
    if ($filter -eq 'lfs') {
        $indexObject = ":$relativePath"
        $indexSizeText = (& git -C $RepositoryRoot cat-file -s $indexObject | Out-String).Trim()
        if ($LASTEXITCODE -ne 0 -or $indexSizeText -notmatch '^\d+$') {
            throw "Could not inspect indexed object for '$relativePath'."
        }
        if ([long]$indexSizeText -le 1024) {
            $indexText = (& git -C $RepositoryRoot show $indexObject | Out-String).Replace("`r`n", "`n").Trim()
            if ($LASTEXITCODE -ne 0) {
                throw "Could not read indexed object for '$relativePath'."
            }
            $indexPointer = $indexText -match '(?s)^version https://git-lfs\.github\.com/spec/v1\noid sha256:[0-9a-f]{64}\nsize \d+$'
        }
    }

    [pscustomobject]@{
        path = $relativePath
        sizeBytes = (Get-Item -LiteralPath $absolutePath).Length
        filter = $filter
        indexPointer = $indexPointer
    }
}

$probePaths = @(
    $lfsExtensions | ForEach-Object { "assets/source/policy-probe$_" }
) + @(
    $textExtensions | ForEach-Object { "game/DojoMojo.Game/policy-probe$_" }
)
$attributeProbes = foreach ($probePath in $probePaths) {
    $attribute = (& git -C $RepositoryRoot check-attr filter -- $probePath | Out-String).Trim()
    if ($LASTEXITCODE -ne 0) {
        throw "git check-attr failed for policy probe '$probePath'."
    }
    [pscustomobject]@{
        path = $probePath
        filter = ($attribute -split ':', 3)[2].Trim()
    }
}

& git -C $RepositoryRoot lfs fsck
$lfsIntegrity = $LASTEXITCODE -eq 0

$inventory = [pscustomobject]@{
    lfsIntegrity = $lfsIntegrity
    files = @($files)
    attributeProbes = @($attributeProbes)
}
Assert-AssetInventory -Inventory $inventory -RequirePointers:$RequireLfsPointers

Write-Output "Asset policy validation passed: $($trackedPaths.Count) tracked paths inspected."
