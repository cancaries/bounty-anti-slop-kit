$ErrorActionPreference = "Stop"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot = Resolve-Path (Join-Path $scriptDir "..")

Write-Host "Validating Bounty Anti-Slop Kit at $repoRoot"

$required = @(
    "README.md",
    "LICENSE",
    "DISCLAIMER.md",
    "CONTRIBUTING.md",
    "SECURITY.md",
    "CODE_OF_CONDUCT.md",
    "PROJECT_SCOPE.md",
    "SUPPORT.md",
    "docs\index.html",
    "docs\demo.md",
    "docs\adoption-playbook.md",
    "docs\customization-guide.md",
    "docs\limitations.md",
    "files\BOUNTY-RULES.md",
    "files\CONTRIBUTING-AI.md",
    "files\MAINTAINER-CANNED-REPLIES.md",
    "files\labels.json",
    "files\.github\PULL_REQUEST_TEMPLATE.md",
    "files\.github\ISSUE_TEMPLATE\bounty.yml",
    "files\.github\copilot-instructions.md",
    "files\.github\workflows\pr-evidence-check.yml.example",
    "scripts\install.ps1",
    "scripts\install.sh"
)

foreach ($path in $required) {
    $full = Join-Path $repoRoot $path
    if (-not (Test-Path -LiteralPath $full)) {
        throw "Missing required file: $path"
    }
}

Get-Content -Raw (Join-Path $repoRoot "files\labels.json") | ConvertFrom-Json | Out-Null
Write-Host "labels.json parses"

$markdownFiles = Get-ChildItem -LiteralPath $repoRoot -Recurse -File -Force |
    Where-Object { $_.Extension -eq ".md" }

foreach ($file in $markdownFiles) {
    $fenceCount = (Select-String -LiteralPath $file.FullName -Pattern '^```' | Measure-Object).Count
    if ($fenceCount % 2 -ne 0) {
        throw "Unbalanced Markdown code fences: $($file.FullName)"
    }
}

Write-Host "Markdown fences are balanced"

$tmp = Join-Path $repoRoot ".tmp-validate-install"
if (Test-Path -LiteralPath $tmp) {
    Remove-Item -LiteralPath $tmp -Recurse -Force
}

New-Item -ItemType Directory -Force -Path (Join-Path $tmp ".github") | Out-Null
Set-Content -LiteralPath (Join-Path $tmp ".github\PULL_REQUEST_TEMPLATE.md") -Value "# Existing template" -Encoding UTF8

& (Join-Path $repoRoot "scripts\install.ps1") -TargetRepo $tmp | Out-Null

if (-not (Test-Path -LiteralPath (Join-Path $tmp ".github\PULL_REQUEST_TEMPLATE.md.example"))) {
    throw "Installer did not preserve existing PR template with .example file"
}

Remove-Item -LiteralPath $tmp -Recurse -Force

Write-Host "Installer safety check passed"
Write-Host "Validation complete"
