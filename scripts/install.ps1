param(
    [Parameter(Mandatory = $true)]
    [string]$TargetRepo
)

$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$kitRoot = Resolve-Path (Join-Path $scriptDir "..")
$sourceRoot = Join-Path $kitRoot "files"

if (-not (Test-Path -LiteralPath $sourceRoot)) {
    throw "Could not find kit files directory: $sourceRoot"
}

if (-not (Test-Path -LiteralPath $TargetRepo)) {
    throw "Target repository does not exist: $TargetRepo"
}

$targetRoot = Resolve-Path $TargetRepo
$sourceRootPath = (Resolve-Path $sourceRoot).Path.TrimEnd([System.IO.Path]::DirectorySeparatorChar, [System.IO.Path]::AltDirectorySeparatorChar)
$sourcePrefix = $sourceRootPath + [System.IO.Path]::DirectorySeparatorChar

Write-Host "Installing Bounty Anti-Slop Kit"
Write-Host "Source: $sourceRoot"
Write-Host "Target: $targetRoot"
Write-Host ""

$files = Get-ChildItem -LiteralPath $sourceRoot -Recurse -File -Force

foreach ($file in $files) {
    $relative = $file.FullName.Substring($sourcePrefix.Length)
    $destination = Join-Path $targetRoot $relative
    $destinationDir = Split-Path -Parent $destination

    if (-not (Test-Path -LiteralPath $destinationDir)) {
        New-Item -ItemType Directory -Force -Path $destinationDir | Out-Null
    }

    if (Test-Path -LiteralPath $destination) {
        $exampleDestination = "$destination.example"
        Copy-Item -LiteralPath $file.FullName -Destination $exampleDestination -Force
        Write-Host "exists  -> wrote example: $relative.example"
    } else {
        Copy-Item -LiteralPath $file.FullName -Destination $destination
        Write-Host "copied  -> $relative"
    }
}

Write-Host ""
Write-Host "Done."
Write-Host "Review copied files before committing them."
