<div align="center">

# Research Copilot

**A task-first scholarly writing, literature synthesis, and manuscript-review system for research workflows.**

Route natural-language requests to the right writing, research, review, and methodology modules. Develop manuscripts, examine evidence, validate research gaps, plan systematic reviews, and prepare bibliometric studies with explicit quality and evidence controls.

<p>
  <img src="https://img.shields.io/badge/Agent_Skill-research--copilot-412991?style=for-the-badge" alt="Research Copilot Agent Skill" />
  <img src="https://img.shields.io/badge/Quality-Research_Controls-1F4D3A?style=for-the-badge" alt="Q1 WoS readiness target" />
  <img src="https://img.shields.io/badge/Review-Kitchenham_%7C_PRISMA_%7C_SEGRESS-0F766E?style=for-the-badge" alt="Systematic review guidance" />
  <img src="https://img.shields.io/badge/Analysis-Bibliometrics-2563EB?style=for-the-badge" alt="Bibliometric analysis" />
  <img src="https://img.shields.io/badge/License-Apache_2.0-64748B?style=for-the-badge&logo=apache&logoColor=white" alt="Apache 2.0 license" />
</p>

<p>
  <a href="https://github.com/nqmn/research-copilot/actions/workflows/build-academic-writer-skill.yml"><img src="https://img.shields.io/badge/Plugin_Package-Build_Workflow-412991?style=for-the-badge&logo=githubactions&logoColor=white" alt="Build Research Copilot packages" /></a>
  <a href="https://github.com/nqmn/research-copilot/tree/main/packages/scholarly-research-writing-review"><img src="https://img.shields.io/badge/Packaged_Skill-View_Package-475569?style=for-the-badge&logo=github&logoColor=white" alt="View packaged skill" /></a>
</p>

[Features](#key-features) · [Workflows](#research-and-writing-workflows) · [Installation](#installation) · [Architecture](#system-architecture) · [Methodology](#systematic-review-compliance) · [Documentation](#documentation)

<sub>Natural-language first · Modular methodology · Explicit evidence provenance · Human-reviewed scholarship</sub>

</div>

---

## Workflow Preview

Research Copilot is designed to be **task-first, not module-first**. Describe the work in ordinary language; the router identifies the task and loads the relevant writing, methodology, discipline, and quality-control modules.

```mermaid
flowchart TD
    A["Natural-language research request"] --> B["Task and output detection"]
    B --> C{"Identify workflow"}
    C --> D["Writing and revision"]
    C --> E["Literature analysis and synthesis"]
    C --> F["SLR / SMS / tertiary review"]
    C --> G["Bibliometric analysis"]
    C --> H["Manuscript diagnosis / reviewer response"]
    D --> I["Section, style and discipline modules"]
    E --> J["Article analysis, comparison and gap validation"]
    F --> K["Review method and compliance gates"]
    G --> L["Dataset, metadata, reproducibility and compliance gates"]
    H --> M["Diagnosis and response workflows"]
    I --> N["Quality and self-review controls"]
    J --> N
    K --> N
    L --> N
    M --> N
    N --> O["Reviewed academic output"]
```

| Workflow | Main purpose |
| :--- | :--- |
| **Writing & revision** | Draft or improve abstracts, introductions, literature reviews, methods, results, discussions and conclusions. |
| **Research analysis** | Analyse individual papers, compare multiple studies, synthesise findings and validate research gaps. |
| **Systematic reviews** | Design and support SLR, SMS and tertiary-study workflows with explicit evidence and execution tracking. |
| **Bibliometrics** | Plan and interpret performance analysis, citation networks, co-citation, bibliographic coupling and keyword co-occurrence. |
| **Manuscript review** | Diagnose weaknesses, assess Q1 readiness, plan revisions and prepare reviewer responses. |
| **Research intelligence** | Design traceable search strategies, formulate research questions, map claims to sources and preserve contradictory evidence. |
| **Statistical intelligence** | Interpret estimates and uncertainty, assess assumptions, and evaluate machine-learning leakage, metrics and robustness. |
| **Citation integrity** | Reconcile in-text citations and references, verify metadata when accessible, and audit claim-level source support. |
| **Reviewer panel** | Simulate relevant editorial, methodological, statistical, domain and reproducibility perspectives with traceable findings. |

---

## Public Plugin Package

Research Copilot includes a portable Agent Plugins package for ChatGPT and Codex. The public package is built from the maintained skill and its supporting references, with listing metadata, onboarding instructions, privacy and terms notices, and validated assets.

- **Build:** `./scripts/build-public-plugin.ps1`
- **Output:** `dist/research-copilot-plugin.zip`
- **Local test source:** `.agents/plugins/marketplace.json`
- **Publication checklist:** [docs/PUBLICATION_CHECKLIST.md](docs/PUBLICATION_CHECKLIST.md)
- **Listing draft:** [docs/PLUGIN_LISTING.md](docs/PLUGIN_LISTING.md)

The initial release is skills-only. It does not include a remote MCP server or independently collect or store user data. Skills-only public submissions may be subject to additional directory eligibility checks. A future MCP-enabled public listing must be planned as a separate initial submission because an MCP server cannot currently be added to an existing skills-only plugin.

## Key Features

<table>
  <tr>
    <td width="50%" valign="top">
      <b>✍️ Scholarly Writing</b><br />
      <sub>Section-aware drafting and revision, rhetorical move guidance, phrase libraries, journal-style overlays and discipline-specific writing support.</sub>
    </td>
    <td width="50%" valign="top">
      <b>🔎 Literature Synthesis</b><br />
      <sub>Single-paper analysis, cross-study comparison, thematic synthesis, contradiction mapping and evidence-based research-gap validation.</sub>
    </td>
  </tr>
  <tr>
    <td valign="top">
      <b>📚 Systematic Review Support</b><br />
      <sub>SLR, SMS and tertiary-study design using relevant review methods, search provenance, screening traceability, extraction controls and reporting checks.</sub>
    </td>
    <td valign="top">
      <b>📊 Bibliometric Analysis</b><br />
      <sub>Research design for Web of Science and Scopus exports, performance analysis, science mapping and tools such as VOSviewer and Bibliometrix.</sub>
    </td>
  </tr>
  <tr>
    <td valign="top">
      <b>🧭 Manuscript Diagnosis</b><br />
      <sub>Structured assessment of contribution, novelty, theoretical grounding, methodological rigour, evidence alignment and journal readiness.</sub>
    </td>
    <td valign="top">
      <b>📝 Reviewer Response</b><br />
      <sub>Major- and minor-revision workflows, point-by-point responses, rebuttal structure and appropriate reviewer-facing tone.</sub>
    </td>
  </tr>
  <tr>
    <td valign="top">
      <b>🎯 Quality Governance</b><br />
      <sub>Q1 WoS readiness, universal task controls, specialist methodology gates, evidence provenance and final self-review.</sub>
    </td>
    <td valign="top">
      <b>🧹 Academic Style Controls</b><br />
      <sub>Cadence, rhythm, transition and humanisation checks to reduce repetitive or formulaic prose without changing the author's intended meaning.</sub>
    </td>
  </tr>
</table>

### Research and evidence integrity

The assistant distinguishes proposed search plans from executed database searches, and separates internal bibliography consistency from external metadata verification and substantive claim support. Statistical reporting includes uncertainty and effect-size interpretation, with explicit leakage checks for machine-learning experiments. Reviewer-panel output is a structured diagnostic simulation, not a substitute for actual peer review.

### Writing and review coverage

| Area | Included guidance |
| :--- | :--- |
| Manuscript sections | Abstract, introduction, literature review, methods, results, discussion and conclusion |
| Rhetorical structure | CARS model, gap identification, novelty positioning and contribution framing |
| Journal styles | Elsevier, IEEE, ACM, Nature and humanities |
| Discipline overlays | Engineering, medicine, social science, humanities and interdisciplinary research |
| Review outputs | Article analysis, literature synthesis, manuscript diagnosis and reviewer responses |
| Quality controls | Q1 WoS readiness, self-review, ambiguity policy and anti-AI writing checks |

---

## Research and Writing Workflows

### 1. Manuscript writing and revision

Research Copilot identifies the requested section and applies the relevant phrase library, rhetorical moves, journal style and discipline overlay. Phrase libraries are treated as **rhetorical resources, not text templates**.

Example:

```text
Use $scholarly-research-assistant.

Write an Introduction for an engineering journal article.
Topic: explainable AI for medical image diagnosis.
Use British English and Elsevier style.
```

### 2. Literature analysis and synthesis

The system supports both individual-paper analysis and synthesis across multiple sources. It should distinguish reported findings from interpretation, compare methods and assumptions, identify contradictions, and avoid asserting a research gap without supporting evidence.

```text
Use $scholarly-research-assistant.

Compare these papers, synthesise their methods and findings,
identify unresolved issues, and propose a defensible research gap.
```

### 3. Manuscript diagnosis

The diagnosis workflow examines contribution, novelty, literature positioning, theoretical grounding, methodological justification, results, discussion, limitations and alignment with the target journal.

```text
Use $scholarly-research-assistant.

Review this manuscript for Q1 WoS readiness.
Identify the highest-impact weaknesses and prioritise the revisions.
```

### 4. Reviewer response

Use the reviewer-response modules to prepare structured, evidence-based replies to major or minor revision comments. Responses should address the reviewer’s concern directly and identify the corresponding manuscript change without claiming revisions that have not been made.

---

## Systematic Review Compliance

Systematic-review support is governed by a review-method layer and a separate compliance-gate layer. The selected method must fit the review type and research domain.

| Framework | Role in the system |
| :--- | :--- |
| **Kitchenham** | Review-process guidance, particularly for software-engineering secondary studies. |
| **PRISMA 2020** | Reporting completeness and transparent presentation of applicable systematic reviews; it is not, by itself, a complete review-conduct methodology. |
| **SEGRESS** | Reporting guidance for software-engineering secondary studies. |
| **Domain-specific guidance** | Selected where the discipline or review type requires a different method or reporting standard. |

### Mandatory review gates

| Gate | What must be controlled |
| :--- | :--- |
| 1. Review design | Review type, rationale, research questions and intended evidence |
| 2. Protocol | Eligibility criteria, information sources, search strategy, screening and synthesis plan |
| 3. Search provenance | Exact executed strings, databases, dates, filters, result counts and exports |
| 4. Screening | Deduplication, title/abstract decisions, full-text decisions and exclusion reasons |
| 5. Quality appraisal | Suitable appraisal criteria, supporting evidence and judgement rationale |
| 6. Data extraction | Consistent extraction fields and traceability to source papers |
| 7. Evidence synthesis | Appropriate synthesis method, convergence, divergence and uncertainty |
| 8. Reporting audit | Reconciled counts, PRISMA/SEGRESS reporting checks and consistency of claims |

### Evidence-state reporting

The system distinguishes the following states:

- **Designed** — a protocol, search strategy or plan has been prepared.
- **Proposed** — an approach is recommended but has not been executed.
- **Executed** — the stated operation was actually performed on identified records or data.
- **Verified** — the execution record and its consistency have been checked.
- **Pending** — required input or work is not yet available.
- **Blocked** — the task cannot proceed reliably with the available evidence.
- **Not applicable** — the item does not apply, with a reason.

> [!IMPORTANT]
> A protocol is not a completed systematic review. Research Copilot must not invent database searches, result counts, screening decisions, exclusion reasons, quality scores, extracted findings or PRISMA flow numbers. A web search is not equivalent to a search of Scopus, Web of Science, IEEE Xplore or another subscription database. If the required database access or export is unavailable, the relevant execution stage remains pending.

### SLR protocol example

```text
Use $scholarly-research-assistant.

Design an SLR protocol for this research topic.
Select an appropriate review type, formulate research questions,
define eligibility criteria, prepare database-specific search strings,
specify screening and quality appraisal procedures,
and create an evidence-extraction and synthesis plan.
Use the relevant methodology and compliance gates.
```

---

## Bibliometric Analysis

The bibliometric workflow aligns the research questions, dataset and analytical techniques before analysis. It distinguishes bibliometric mapping from systematic content synthesis and meta-analysis.

| Technique | Main analytical purpose |
| :--- | :--- |
| **Performance analysis** | Publication productivity and impact |
| **Citation analysis** | Influential publications and citation patterns |
| **Co-citation analysis** | Intellectual foundations and shared knowledge bases |
| **Bibliographic coupling** | Relatedness among current publications and research fronts |
| **Co-word analysis** | Conceptual themes and topic evolution |
| **Co-authorship analysis** | Collaboration patterns among researchers and institutions |

Typical data sources and tools include Web of Science, Scopus, VOSviewer, Bibliometrix, CiteSpace and Gephi. Actual analysis requires the relevant bibliographic export or accessible dataset; the system must not imply that an analysis was executed when only a study design has been prepared.

---

## Installation

### 1. Skills CLI

Install the repository using the Skills CLI:

```bash
npx skills add nqmn/academic_writer
```

The repository root provides the **SKILL.md** entry point and **agents/openai.yaml** interface metadata.

To refresh an existing installation, run the same command again. If the local harness does not update the installed copy, remove the old skill directory and reinstall it.

### 2. ChatGPT Skill ZIP

A self-contained ChatGPT upload package is built automatically by GitHub Actions.

1. Open [Build Research Copilot Skill](https://github.com/nqmn/research-copilot/actions/workflows/build-scholarly-research-assistant-skill.yml).
2. Open the latest successful workflow run.
3. Download the **scholarly-research-assistant-skill** artifact.
4. Extract or upload the generated **scholarly-research-assistant.zip** through the Skills interface available in your ChatGPT workspace.

The workflow validates the package and retains its artifact for 30 days.

### 3. Build locally

On Windows with PowerShell:

```powershell
./scripts/build-chatgpt-skill.ps1
```

The script synchronises the bundled references, checks required files and explicit skill references, validates the ZIP structure, and writes:

```text
dist/scholarly-research-assistant.zip
```

The archive contains **SKILL.md**, **agents/openai.yaml** and **references/** at its root.

### 4. Claude Code and other Agent Skills runtimes

The repository includes Claude Code plugin metadata in **.claude-plugin/plugin.json** and a packaged skill under **packages/scholarly-research-writing-review/**. Use the installation mechanism supported by the target runtime and retain the supporting **references/** directory alongside the packaged **SKILL.md**.

---

## Usage

Natural-language requests are the primary invocation path. Explicit skill invocation is also supported:

```text
Use $scholarly-research-assistant.
```

| Task | Example request |
| :--- | :--- |
| Section drafting | "Write an abstract for this study using the target journal style." |
| Literature review | "Synthesise these papers thematically and identify contradictions." |
| Research gap | "Validate whether this proposed research gap is supported by the literature." |
| SLR | "Design an SLR protocol and apply the systematic-review compliance gates." |
| Bibliometrics | "Plan a bibliometric analysis using this Scopus export." |
| Manuscript review | "Assess this paper for Q1 readiness and prioritise the major weaknesses." |
| Reviewer response | "Prepare a point-by-point response to these reviewer comments." |

Optional **open-*** labels are text-based routing conventions, not required native commands. See [COMMANDS.md](COMMANDS.md) for the supported labels.

---

## System Architecture

Research Copilot is a modular instruction system. The root **SKILL.md** provides the agent entry point; the router selects relevant modules; specialist workflows and methodology notes govern the task; and quality controls are applied before the output is returned.

```mermaid
flowchart TB
    subgraph ENTRY["Agent entry points"]
        SKILL["SKILL.md"]
        META["agents/openai.yaml"]
        PLUGIN[".claude-plugin/plugin.json"]
    end
    subgraph ROUTING["Task routing"]
        ROUTER["runtime/router.md"]
        MANIFEST["runtime/agent_manifest.yml"]
        AMBIG["runtime/ambiguity_policy.md"]
    end
    subgraph MODULES["Specialist modules"]
        WRITING["Phrases and rhetorical moves"]
        REVIEW["Literature and manuscript workflows"]
        SLR["SLR / SMS methodology"]
        BIB["Bibliometric methodology"]
        DISC["Discipline and journal overlays"]
    end
    subgraph GOVERNANCE["Quality and evidence controls"]
        Q1["Q1 WoS readiness"]
        SELF["Self-review protocol"]
        GATES["SLR compliance gates"]
        ANTI["Anti-AI writing controls"]
    end
    SKILL --> ROUTER
    META --> ROUTER
    PLUGIN --> SKILL
    ROUTER --> MANIFEST
    ROUTER --> AMBIG
    ROUTER --> MODULES
    MODULES --> GOVERNANCE
```

### Key architectural principles

- **Task-first routing:** users describe the task; the system infers the relevant modules.
- **Modular design:** writing, review, methodology, discipline and style guidance are maintained separately.
- **Evidence integrity:** planned work is not reported as executed or verified work.
- **Quality governance:** substantial outputs receive self-review and relevant quality checks.
- **Human responsibility:** researchers remain responsible for methodological decisions, evidence interpretation and final scholarly claims.

---

## Repository Structure

```text
academic_writer/
├── SKILL.md                   # Main Agent Skill entry point
├── AGENTS.md                  # Full academic behaviour specification
├── agents/
│   └── openai.yaml            # OpenAI skill interface metadata
├── .claude-plugin/            # Claude Code plugin metadata
├── runtime/                   # Router, prompt, ambiguity policy and manifest
├── standards/                 # Q1 readiness and self-review controls
├── workflows/                 # Article analysis, synthesis and diagnosis
├── methodology/               # SLR, bibliometrics and gap validation
│   └── source_notes/          # Local methodology reference notes
├── phrases/                   # Section and rhetorical phrase libraries
├── rhetorical_moves/          # CARS, gap, novelty and contribution guidance
├── styles/                    # Journal and venue overlays
├── disciplines/               # Discipline-specific overlays
├── anti_ai/                   # Cadence, rhythm and humanisation controls
├── reviewer_response/         # Rebuttal and revision workflows
├── notes/                     # Academic style and structure notes
├── packages/
│   └── scholarly-research-writing-review/
│       ├── SKILL.md           # Self-contained packaged skill
│       ├── agents/
│       └── references/        # Bundled runtime references
├── scripts/                   # Package synchronisation and build scripts
├── docs/                      # Standalone documentation site
├── TEST_CASES.md              # Routing and quality validation cases
├── METHODOLOGY_SOURCES.md     # Methodology source index
└── LICENSE                    # Apache License 2.0
```

---

## Documentation

| Document | Description |
| :--- | :--- |
| [AGENTS.md](AGENTS.md) | Main academic behaviour and writing specification |
| [SKILL.md](SKILL.md) | Agent Skill entry point and module-routing instructions |
| [AUTO_ROUTING_RULES.md](AUTO_ROUTING_RULES.md) | Concise natural-language routing rules |
| [COMMANDS.md](COMMANDS.md) | Optional **open-*** routing labels |
| [TEST_CASES.md](TEST_CASES.md) | Routing and quality validation cases |
| [Q1 Readiness](standards/q1_wos_readiness.md) | Default manuscript quality standard |
| [Self-review Protocol](standards/self_review_protocol.md) | Final quality-control procedure |
| [Phrasebank Usage Protocol](phrases/phrasebank_usage_protocol.md) | Rhetorical guidance, phrase adaptation and evidence-integrity controls |
| [Module Compliance Framework](standards/module_compliance_framework.md) | Universal task, provenance, method-fit and evidence controls |
| [Writing Quality Gates](standards/writing_quality_gates.md) | Acceptance checks for phrasebank, rhetorical, style, discipline and prose modules |
| [Bibliometric Compliance Gates](methodology/bibliometric_compliance_gates.md) | Dataset, metadata, parameter, reproducibility and reporting controls |
| [Theoretical Framework Compliance Gates](methodology/theoretical_framework_compliance_gates.md) | Theory fit, construct logic and study-alignment checks |
| [Literature Synthesis Compliance Gates](workflows/literature_synthesis_compliance_gates.md) | Multi-paper evidence and synthesis checks |
| [Article Analysis Compliance Gates](workflows/research_article_analysis_compliance_gates.md) | Single-paper extraction and traceability checks |
| [Manuscript Diagnosis Compliance Gates](workflows/manuscript_diagnosis_compliance_gates.md) | Diagnosis evidence, severity and verdict controls |
| [Reviewer Response Compliance Gates](reviewer_response/compliance_gates.md) | Comment coverage and verified revision controls |
| [SLR Methodology](methodology/slr_kitchenham.md) | Systematic-review process guidance |
| [SLR Compliance Gates](methodology/slr_compliance_gates.md) | Evidence, execution and reporting controls |
| [Bibliometric Methodology](methodology/bibliometric_analysis.md) | Bibliometric study design and analysis guidance |
| [Methodology Sources](METHODOLOGY_SOURCES.md) | Local methodology source index |
| [Documentation Site](docs/index.html) | Standalone project overview |

---

## Attribution and Foundations

Research Copilot is a derivative academic-agent framework informed by established academic-writing and research-methodology sources.

- **Academic Phrasebank (2023 Enhanced Edition)** by **Dr John Morley** — the primary phraseological and rhetorical foundation for academic writing support.
- **Kitchenham & Charters, EBSE-2007-01** — systematic review process guidance, particularly for software engineering.
- **PRISMA 2020** — systematic-review reporting guidance.
- **SEGRESS** — reporting guidance for software-engineering secondary studies.
- **Bibliometric research literature** — informs the repository's bibliometric design and analysis modules.

The anti-AI writing-control layer is adapted for formal academic use from a separate humaniser-style approach informed by public discussions of common AI-writing signals.

> Research Copilot is not the Academic Phrasebank itself and is not an official Academic Phrasebank product. Phraseological and methodological foundations are adapted into a modular agent workflow; they should not be treated as a substitute for the original sources.

---

## Privacy, Evidence and Research Responsibility

Research Copilot is an instruction and workflow system. It does not independently guarantee access to subscription databases, execute searches in every academic index, verify every citation, or establish the truth of a research claim.

- Supply the relevant papers, database exports or verifiable records for evidence-based synthesis.
- Verify references, extracted values and quotations against their original sources.
- Record actual search strategies, dates, filters and result counts when conducting systematic reviews.
- Keep human researchers responsible for protocol approval, eligibility decisions, quality appraisal, interpretation and final claims.
- Follow the target journal's, institution's and funder's policies on AI assistance and disclosure.

---

## License

Distributed under the [Apache License 2.0](LICENSE).

<div align="center">

**Research Copilot** · Structured academic writing and evidence-aware research workflows.

<sub>An independent scholarly writing and review framework. Not an official Academic Phrasebank product.</sub>

</div>


### GitHub Actions artifact retention

Temporary build and packaging artifacts are retained for one day. They are intended for immediate CI inspection and download, not long-term distribution; published packages should be obtained from the repository's release or documented installation channel. The approved 2026-12-17 cleanup removed 11 completed-run artifacts (1.85 MiB), skipped active/unknown runs, and verified a zero-artifact inventory.
