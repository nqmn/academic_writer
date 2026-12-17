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
if ($skillText -notmatch '(?m)^name:\s*scholarly-research-assistant\s*$') {
    throw "Packaged SKILL.md must declare name: scholarly-research-assistant."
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
    "references/methodology/bibliometric_analysis.md",
    "references/research_intelligence/source_discovery.md",
    "references/research_intelligence/search_strategy.md",
    "references/research_intelligence/claim_evidence_matching.md",
    "references/research_intelligence/research_question_design.md",
    "references/research_intelligence/evidence_integrity_compliance_gates.md",
    "references/methodology/statistical_analysis.md",
    "references/methodology/statistical_compliance_gates.md",
    "references/workflows/statistical_results_interpreter.md",
    "references/workflows/citation_integrity_audit.md",
    "references/workflows/citation_integrity_compliance_gates.md",
    "references/workflows/reviewer_panel.md",
    "references/workflows/reviewer_panel_compliance_gates.md",
    "references/standards/module_compliance_framework.md",
    "references/standards/writing_quality_gates.md",
    "references/phrases/phrasebank_usage_protocol.md",
    "references/methodology/bibliometric_compliance_gates.md",
    "references/methodology/theoretical_framework_compliance_gates.md",
    "references/methodology/gap_validation.md",
    "references/workflows/literature_synthesis_compliance_gates.md",
    "references/workflows/research_article_analysis_compliance_gates.md",
    "references/workflows/manuscript_diagnosis_compliance_gates.md",
    "references/reviewer_response/compliance_gates.md"
)

foreach ($relativePath in $requiredFiles) {
    $nativeRelativePath = $relativePath.Replace('/', [System.IO.Path]::DirectorySeparatorChar)
    $fullPath = Join-Path $packageRoot $nativeRelativePath
    if (-not (Test-Path -LiteralPath $fullPath)) {
        throw "Required skill reference is missing: $relativePath"
    }
}

# Run module-to-gate coverage checks after the source references have been synchronised.
$complianceValidator = Join-Path $scriptRoot "validate-module-compliance.ps1"
if (-not (Test-Path -LiteralPath $complianceValidator)) {
    throw "Module compliance validator not found: $complianceValidator"
}
& $complianceValidator

# Verify every explicit reference path used by SKILL.md resolves inside the package.
$referencePaths = [regex]::Matches($skillText, 'references/[A-Za-z0-9_./-]+\.(?:md|yml|yaml)') |
    ForEach-Object { $_.Value } |
    Sort-Object -Unique

foreach ($relativePath in $referencePaths) {
    $nativeRelativePath = $relativePath.Replace('/', [System.IO.Path]::DirectorySeparatorChar)
    $fullPath = Join-Path $packageRoot $nativeRelativePath
    if (-not (Test-Path -LiteralPath $fullPath)) {
        throw "SKILL.md contains a broken reference: $relativePath"
    }
}

New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
$zipPath = Join-Path $OutputDirectory "scholarly-research-assistant.zip"
if (Test-Path -LiteralPath $zipPath) {
    Remove-Item -LiteralPath $zipPath -Force
}

# Archive the contents, not the parent directory, so SKILL.md is at the ZIP root.
Compress-Archive -Path (Join-Path $packageRoot "*") -DestinationPath $zipPath -CompressionLevel Optimal -Force

# Inspect the archive itself before declaring the build successful.
Add-Type -AssemblyName System.IO.Compression.FileSystem
$archive = [System.IO.Compression.ZipFile]::OpenRead($zipPath)
try {
    $entryNames = @($archive.Entries | ForEach-Object { $_.FullName })
    foreach ($requiredEntry in @("SKILL.md", "agents/openai.yaml", "references/AGENTS.md")) {
        if ($entryNames -notcontains $requiredEntry) {
            throw "ZIP is missing required root entry: $requiredEntry"
        }
    }
    if ($entryNames -match '^scholarly-research-writing-review/') {
        throw "ZIP contains an unwanted parent directory; SKILL.md must be at the archive root."
    }
    $entryCount = $entryNames.Count
}
finally {
    $archive.Dispose()
}

$file = Get-Item -LiteralPath $zipPath
Write-Host "Built Scholarly Research Assistant skill package: $zipPath"
Write-Host "ZIP validation passed: $entryCount entries; $([math]::Round($file.Length / 1KB, 1)) KB."
