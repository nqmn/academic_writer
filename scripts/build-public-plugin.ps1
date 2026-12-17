param(
    [string]$OutputDirectory = ""
)

$ErrorActionPreference = "Stop"

$scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot = Split-Path -Parent $scriptRoot
$syncScript = Join-Path $scriptRoot "sync-skill-package.ps1"
$packageRoot = Join-Path (Join-Path $repoRoot "packages") "scholarly-research-writing-review"
$pluginSourceRoot = Join-Path (Join-Path $repoRoot "plugins") "research-copilot"

if ([string]::IsNullOrWhiteSpace($OutputDirectory)) {
    $OutputDirectory = Join-Path $repoRoot "dist"
}

if (-not (Test-Path -LiteralPath $pluginSourceRoot)) {
    throw "Plugin source directory not found: $pluginSourceRoot"
}
if (-not (Test-Path -LiteralPath (Join-Path $pluginSourceRoot "plugin.json"))) {
    throw "Portable plugin manifest is missing."
}

# Refresh generated references before assembling the distributable.
& $syncScript -Quiet

$sourceSkill = Join-Path $packageRoot "SKILL.md"
$sourceReferences = Join-Path $packageRoot "references"
foreach ($path in @($sourceSkill, $sourceReferences)) {
    if (-not (Test-Path -LiteralPath $path)) {
        throw "Packaged skill source is missing: $path"
    }
}

New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
$stagingRoot = Join-Path $OutputDirectory "research-copilot-plugin"
if (Test-Path -LiteralPath $stagingRoot) {
    Remove-Item -LiteralPath $stagingRoot -Recurse -Force
}
New-Item -ItemType Directory -Path $stagingRoot -Force | Out-Null

Copy-Item -LiteralPath (Join-Path $pluginSourceRoot "plugin.json") -Destination $stagingRoot -Force
Copy-Item -LiteralPath (Join-Path $pluginSourceRoot "assets") -Destination (Join-Path $stagingRoot "assets") -Recurse -Force

foreach ($rootFile in @("LICENSE", "PRIVACY.md", "TERMS.md", "THIRD_PARTY_NOTICES.md")) {
    $sourcePath = Join-Path $repoRoot $rootFile
    if (-not (Test-Path -LiteralPath $sourcePath)) {
        throw "Required publication disclosure is missing: $rootFile"
    }
    Copy-Item -LiteralPath $sourcePath -Destination (Join-Path $stagingRoot $rootFile) -Force
}

$skillRoot = Join-Path (Join-Path $stagingRoot "skills") "research-copilot"
New-Item -ItemType Directory -Path $skillRoot -Force | Out-Null

$skillText = Get-Content -LiteralPath $sourceSkill -Raw
$skillText = $skillText -replace '(?m)^name:\s*scholarly-research-assistant\s*$', 'name: research-copilot'
$skillText = $skillText -replace '(?m)^# Scholarly Research Assistant\s*$', '# Research Copilot'
$skillText = $skillText -replace 'Scholarly Research Assistant', 'Research Copilot'
if ($skillText -notmatch '(?m)^name:\s*research-copilot\s*$') {
    throw "The bundled skill must declare name: research-copilot."
}
Set-Content -LiteralPath (Join-Path $skillRoot "SKILL.md") -Value $skillText -Encoding utf8

$referencesDestination = Join-Path $skillRoot "references"
New-Item -ItemType Directory -Path $referencesDestination -Force | Out-Null
Get-ChildItem -LiteralPath $sourceReferences -Force | ForEach-Object {
    Copy-Item -LiteralPath $_.FullName -Destination $referencesDestination -Recurse -Force
}

# Validate the portable Agent Plugins manifest and OpenAI listing metadata.
$manifestPath = Join-Path $stagingRoot "plugin.json"
try {
    $manifest = Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json -Depth 100
}
catch {
    throw "plugin.json is not valid JSON: $($_.Exception.Message)"
}

if ($manifest.'$schema' -ne "https://agent-plugins.org/schemas/1.0.0/plugin.schema.json") {
    throw "plugin.json must declare the portable Agent Plugins schema."
}
if ($manifest.name -ne "research-copilot") {
    throw "Plugin package name must be research-copilot."
}
if ($manifest.version -notmatch '^\d+\.\d+\.\d+([+-][0-9A-Za-z.-]+)?$') {
    throw "Plugin version must use semantic versioning."
}
if (-not $manifest.license) {
    throw "Plugin license metadata is missing."
}

$openAi = $manifest.extensions.'com.openai'
if (-not $openAi) {
    throw "OpenAI extension metadata is missing."
}
if ($openAi.onboardingSkill -ne "./skills/research-copilot/SKILL.md") {
    throw "onboardingSkill must point to ./skills/research-copilot/SKILL.md."
}

$interface = $openAi.interface
$requiredFields = @("displayName", "shortDescription", "longDescription", "developerName", "category", "privacyPolicyURL", "termsOfServiceURL", "logo", "composerIcon")
foreach ($field in $requiredFields) {
    if ([string]::IsNullOrWhiteSpace([string]$interface.$field)) {
        throw "Required plugin listing field is missing: $field"
    }
}
if ($interface.displayName.Length -gt 30) { throw "displayName exceeds 30 characters." }
if ($interface.shortDescription.Length -gt 30) { throw "shortDescription exceeds 30 characters." }
if ($interface.longDescription.Length -gt 4000) { throw "longDescription exceeds 4000 characters." }
if ($interface.developerName.Length -gt 80) { throw "developerName exceeds 80 characters." }
if ($interface.category -ne "Productivity") { throw "Review the plugin category against the current dashboard category list." }

foreach ($urlField in @("websiteURL", "supportURL", "privacyPolicyURL", "termsOfServiceURL")) {
    $url = [string]$interface.$urlField
    if (-not [string]::IsNullOrWhiteSpace($url) -and $url -notmatch '^https://[^\s]+$') {
        throw "$urlField must be a valid HTTPS URL."
    }
}

if (@($interface.defaultPrompt).Count -gt 3) {
    throw "At most three default prompts may be included."
}
foreach ($prompt in @($interface.defaultPrompt)) {
    if ([string]$prompt -match '[\r\n]' -or ([string]$prompt).Length -gt 128) {
        throw "Each default prompt must be a single line of at most 128 characters."
    }
}

foreach ($assetField in @("logo", "composerIcon")) {
    $relativeAsset = ([string]$interface.$assetField).Replace("./", "")
    $assetPath = Join-Path $stagingRoot $relativeAsset
    if (-not (Test-Path -LiteralPath $assetPath)) {
        throw "$assetField references a missing asset: $relativeAsset"
    }
    if ((Get-Item -LiteralPath $assetPath).Length -gt 5MB) {
        throw "$assetField exceeds the 5 MiB asset limit."
    }
}

# This release is intentionally skills-only. Adding MCP later requires a new public plugin submission.
if (Test-Path -LiteralPath (Join-Path $stagingRoot "mcp.json")) {
    throw "This release is skills-only; do not include an MCP server without a reviewed initial-submission plan."
}

# Resolve every explicit reference path used by the skill.
$bundledSkillPath = Join-Path $skillRoot "SKILL.md"
$bundledSkillText = Get-Content -LiteralPath $bundledSkillPath -Raw
$referencePaths = [regex]::Matches($bundledSkillText, 'references/[A-Za-z0-9_./-]+\.(?:md|yml|yaml)') |
    ForEach-Object { $_.Value } |
    Sort-Object -Unique

foreach ($relativePath in $referencePaths) {
    $nativeRelativePath = $relativePath.Replace('/', [System.IO.Path]::DirectorySeparatorChar)
    $fullPath = Join-Path $skillRoot $nativeRelativePath
    if (-not (Test-Path -LiteralPath $fullPath)) {
        throw "Bundled SKILL.md contains a broken reference: $relativePath"
    }
}

# Block common accidental credential patterns from entering the public archive.
$secretPatterns = @(
    'sk-[A-Za-z0-9]{20,}',
    'gh[pousr]_[A-Za-z0-9]{20,}',
    '-----BEGIN (RSA |EC |OPENSSH )?PRIVATE KEY-----'
)
Get-ChildItem -LiteralPath $stagingRoot -File -Recurse | ForEach-Object {
    $fileText = Get-Content -LiteralPath $_.FullName -Raw -ErrorAction SilentlyContinue
    foreach ($pattern in $secretPatterns) {
        if ($fileText -match $pattern) {
            throw "Possible credential material detected in package file: $($_.FullName)"
        }
    }
}

$zipPath = Join-Path $OutputDirectory "research-copilot-plugin.zip"
if (Test-Path -LiteralPath $zipPath) {
    Remove-Item -LiteralPath $zipPath -Force
}
Compress-Archive -Path (Join-Path $stagingRoot "*") -DestinationPath $zipPath -CompressionLevel Optimal -Force

# Inspect the actual ZIP: required files must be at the archive root and no parent folder may wrap the package.
Add-Type -AssemblyName System.IO.Compression.FileSystem
$archive = [System.IO.Compression.ZipFile]::OpenRead($zipPath)
try {
    $entryNames = @($archive.Entries | ForEach-Object { $_.FullName })
    foreach ($requiredEntry in @(
        "plugin.json",
        "skills/research-copilot/SKILL.md",
        "assets/icon.svg",
        "assets/logo.svg",
        "PRIVACY.md",
        "TERMS.md",
        "THIRD_PARTY_NOTICES.md",
        "LICENSE"
    )) {
        if ($entryNames -notcontains $requiredEntry) {
            throw "Plugin ZIP is missing required entry: $requiredEntry"
        }
    }
    if ($entryNames -match '^research-copilot-plugin/') {
        throw "Plugin ZIP contains an unwanted parent directory; plugin.json must be at archive root."
    }
    if ($entryNames | Where-Object { $_ -match '(^|/)\.env($|\.)|(^|/)(secrets?|credentials?)(/|\.)' }) {
        throw "Plugin ZIP contains a prohibited secret or credential file path."
    }
    $entryCount = $entryNames.Count
}
finally {
    $archive.Dispose()
}

$file = Get-Item -LiteralPath $zipPath
Write-Host "Built Research Copilot public plugin package: $zipPath"
Write-Host "ZIP validation passed: $entryCount entries; $([math]::Round($file.Length / 1KB, 1)) KB."
Write-Host "Package type: skills-only; no MCP server or external data service is included."
