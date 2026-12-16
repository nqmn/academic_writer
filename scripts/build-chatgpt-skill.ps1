param(
    [string]$OutputDirectory = ""
)

$ErrorActionPreference = "Stop"

$scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot = Split-Path -Parent $scriptRoot
$syncScript = Join-Path $scriptRoot "sync-skill-package.ps1"
$packageRoot = Join-Path (Join-Path $repoRoot "packages") "scholarly-research-writing-review"
$skillFile = Join-Path $packageRoot "SKILL.md"
$agentMetadata = Join-Path (Join-Path $packageRoot "agents") "openai.yaml"

if ([string]::IsNullOrWhiteSpace($OutputDirectory)) {
    $OutputDirectory = Join-Path $repoRoot "dist"
}

# Rebuild generated references and copy current OpenAI interface metadata.
& $syncScript -Quiet

if (-not (Test-Path -LiteralPath $skillFile)) {
    throw "Packaged SKILL.md not found: $skillFile"
}
if (-not (Test-Path -LiteralPath $agentMetadata)) {
    throw "Packaged agents/openai.yaml not found: $agentMetadata"
}

$skillText = Get-Content -LiteralPath $skillFile -Raw
if ($skillText -notmatch '(?m)^name:\s*academic-writer\s*$') {
    throw "Packaged SKILL.md must declare name: academic-writer."
}

$requiredFiles = @(
    "references/AGENTS.md",
    "references/runtime/agent_manifest.yml",
    "references/standards/self_review_protocol.md",
    "references/methodology/slr_kitchenham.md",
    "references/methodology/slr_compliance_gates.md",
    "references/methodology/source_manifest.yml",
    "references/methodology/source_notes/prisma_2020_core.md",
    "references/methodology/source_notes/segress_core.md",
    "references/methodology/bibliometric_analysis.md"
)

foreach ($relativePath in $requiredFiles) {
    $nativeRelativePath = $relativePath.Replace('/', [System.IO.Path]::DirectorySeparatorChar)
    $fullPath = Join-Path $packageRoot $nativeRelativePath
    if (-not (Test-Path -LiteralPath $fullPath)) {
        throw "Required skill reference is missing: $relativePath"
    }
}

New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
$zipPath = Join-Path $OutputDirectory "academic-writer.zip"
if (Test-Path -LiteralPath $zipPath) {
    Remove-Item -LiteralPath $zipPath -Force
}

# Archive the contents, not the parent directory, so SKILL.md is at the ZIP root.
Compress-Archive -Path (Join-Path $packageRoot "*") -DestinationPath $zipPath -CompressionLevel Optimal -Force

Write-Host "Built Academic Writer skill package: $zipPath"
