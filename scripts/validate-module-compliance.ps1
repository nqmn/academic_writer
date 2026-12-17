param(
    [switch]$Quiet
)

$ErrorActionPreference = "Stop"
$scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot = Split-Path -Parent $scriptRoot
$packageRoot = Join-Path (Join-Path $repoRoot "packages") "scholarly-research-writing-review"
$referencesRoot = Join-Path $packageRoot "references"

$requiredGates = @(
    "research_intelligence/evidence_integrity_compliance_gates.md",
    "methodology/statistical_compliance_gates.md",
    "workflows/citation_integrity_compliance_gates.md",
    "workflows/reviewer_panel_compliance_gates.md",
    "standards/module_compliance_framework.md",
    "standards/writing_quality_gates.md",
    "methodology/slr_compliance_gates.md",
    "methodology/bibliometric_compliance_gates.md",
    "methodology/gap_validation.md",
    "methodology/theoretical_framework_compliance_gates.md",
    "workflows/literature_synthesis_compliance_gates.md",
    "workflows/research_article_analysis_compliance_gates.md",
    "workflows/manuscript_diagnosis_compliance_gates.md",
    "reviewer_response/compliance_gates.md"
)

$requiredModules = @(
    "research_intelligence/source_discovery.md",
    "research_intelligence/search_strategy.md",
    "research_intelligence/claim_evidence_matching.md",
    "research_intelligence/research_question_design.md",
    "methodology/statistical_analysis.md",
    "workflows/statistical_results_interpreter.md",
    "workflows/citation_integrity_audit.md",
    "workflows/reviewer_panel.md"
)
foreach ($relativePath in $requiredModules) {
    $sourcePath = Join-Path $repoRoot $relativePath
    $packagePath = Join-Path $referencesRoot $relativePath
    if (-not (Test-Path -LiteralPath $sourcePath)) {
        throw "Source specialist module is missing: $relativePath"
    }
    if (-not (Test-Path -LiteralPath $packagePath)) {
        throw "Packaged specialist module is missing after sync: references/$relativePath"
    }
}

$workflowPath = Join-Path $repoRoot ".github/workflows/build-academic-writer-skill.yml"
$workflowText = Get-Content -LiteralPath $workflowPath -Raw
$readmeText = Get-Content -LiteralPath (Join-Path $repoRoot "README.md") -Raw
if (-not $workflowText.Contains(".github/workflows/build-academic-writer-skill.yml")) {
    throw "Build workflow path filter does not reference its actual filename."
}
if (-not $workflowText.Contains("research_intelligence/**")) {
    throw "Build workflow does not trigger for research_intelligence changes."
}
if (-not $workflowText.Contains("pull_request:")) {
    throw "Build workflow must validate pull requests targeting main."
}
if (-not $readmeText.Contains("actions/workflows/build-academic-writer-skill.yml")) {
    throw "README build badge or workflow link does not match the actual workflow filename."
}

foreach ($relativePath in $requiredGates) {
    $sourcePath = Join-Path $repoRoot $relativePath
    $packagePath = Join-Path $referencesRoot $relativePath
    if (-not (Test-Path -LiteralPath $sourcePath)) {
        throw "Source compliance gate is missing: $relativePath"
    }
    if (-not (Test-Path -LiteralPath $packagePath)) {
        throw "Packaged compliance gate is missing after sync: references/$relativePath"
    }
}

$phraseProtocol = Join-Path $repoRoot "phrases/phrasebank_usage_protocol.md"
$packagedPhraseProtocol = Join-Path $referencesRoot "phrases/phrasebank_usage_protocol.md"
if (-not (Test-Path -LiteralPath $phraseProtocol) -or -not (Test-Path -LiteralPath $packagedPhraseProtocol)) {
    throw "Phrasebank Usage Protocol is missing from the source or packaged skill."
}

$rootSkill = Get-Content -LiteralPath (Join-Path $repoRoot "SKILL.md") -Raw
$packageSkill = Get-Content -LiteralPath (Join-Path $packageRoot "SKILL.md") -Raw
$manifest = Get-Content -LiteralPath (Join-Path $repoRoot "runtime/agent_manifest.yml") -Raw
$router = Get-Content -LiteralPath (Join-Path $repoRoot "runtime/router.md") -Raw
$autoRouting = Get-Content -LiteralPath (Join-Path $repoRoot "AUTO_ROUTING_RULES.md") -Raw
$tests = Get-Content -LiteralPath (Join-Path $repoRoot "TEST_CASES.md") -Raw
$sourceManifest = Get-Content -LiteralPath (Join-Path $repoRoot "methodology/source_manifest.yml") -Raw
$framework = Get-Content -LiteralPath (Join-Path $repoRoot "standards/module_compliance_framework.md") -Raw

foreach ($relativePath in $requiredGates) {
    $packageReference = "references/$relativePath"
    if (-not $packageSkill.Contains($packageReference)) {
        throw "Packaged SKILL.md does not route to $packageReference"
    }
    if (-not $manifest.Contains($relativePath)) {
        throw "Runtime manifest does not register $relativePath"
    }
    if (-not $router.Contains($relativePath)) {
        throw "Runtime router does not mention $relativePath"
    }
    if (-not $autoRouting.Contains($relativePath)) {
        throw "Auto-routing rules do not mention $relativePath"
    }
}

foreach ($relativePath in @(
    "standards/module_compliance_framework.md",
    "standards/writing_quality_gates.md",
    "methodology/bibliometric_compliance_gates.md",
    "methodology/theoretical_framework_compliance_gates.md",
    "workflows/literature_synthesis_compliance_gates.md",
    "workflows/research_article_analysis_compliance_gates.md",
    "workflows/manuscript_diagnosis_compliance_gates.md",
    "reviewer_response/compliance_gates.md",
    "phrases/phrasebank_usage_protocol.md"
)) {
    if (-not $rootSkill.Contains($relativePath)) {
        throw "Root SKILL.md does not route to $relativePath"
    }
}

foreach ($sourceId in @("donthu_bibliometric_2021", "ozturk_bibliometric_design_2024", "passas_bibliometric_steps_2024")) {
    if (-not $sourceManifest.Contains($sourceId)) {
        throw "Bibliometric source manifest entry is missing: $sourceId"
    }
}

foreach ($caseId in 27..41) {
    if (-not $tests.Contains(("## Case {0}:" -f $caseId))) {
        throw "Compliance test case is missing: Case $caseId"
    }
}

if (-not $manifest.Contains("phrase_protocols:") -or -not $manifest.Contains("phrases/phrasebank_usage_protocol.md")) {
    throw "Runtime manifest does not register the Phrasebank Usage Protocol."
}

if (-not $manifest.Contains("apply_module_compliance_framework_by_default: true")) {
    throw "Runtime manifest does not enable the universal compliance framework by default."
}

$requiredCoverageRows = @(
    "All substantial tasks",
    "Manuscript sections, abstracts, methods, results, discussion, conclusions",
    "Phrase libraries and Phrasebank protocol",
    "Rhetorical moves",
    "Journal styles, discipline overlays, spelling, sentence, paragraph, and presentation notes",
    "Anti-AI cadence, rhythm, transition, and humanisation modules",
    "Research-gap identification and novelty positioning",
    "Theoretical or conceptual framework selection and construction",
    "Single-paper extraction and analysis",
    "Multi-paper comparison and literature synthesis",
    "SLR, SMS, and tertiary studies",
    "Bibliometric analysis and science mapping",
    "Manuscript diagnosis and Q1 readiness assessment",
    "Reviewer responses and rebuttals",
    "Paper structure and presentation outputs",
    "Source discovery, search strategy, and research-question design",
    "Claim-to-source matching and evidence coverage",
    "Statistical inference, quantitative reporting, and regression",
    "Machine-learning and computational model evaluation",
    "Citation and bibliography integrity audits",
    "Multi-perspective reviewer-panel simulations"
)
foreach ($coverageRow in $requiredCoverageRows) {
    if (-not $framework.Contains($coverageRow)) {
        throw "Module compliance coverage map is missing: $coverageRow"
    }
}

if (-not $Quiet) {
    Write-Host "Module compliance validation passed: $($requiredGates.Count) specialist/common gates, Phrasebank protocol, manifest, router, source provenance and test cases."
}
