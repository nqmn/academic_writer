# Module Compliance Framework

## Purpose

This framework is the common control layer for every substantial Scholarly Research Assistant task. It ensures that the correct specialist module is selected, the work is performed only to the level supported by available inputs, and claims about completion are backed by inspectable evidence.

A compliance gate is not simply a writing checklist. It is an acceptance condition for a task or stage. A task may be well written but still fail a methodological gate because its dataset, source evidence, or execution record is missing.

## Common work-state vocabulary

Use these states consistently across specialist modules:

- **Designed** — a protocol, plan, search strategy, analysis plan, or response plan has been prepared.
- **Proposed** — a method or action is recommended but has not been approved or performed.
- **Executed** — the stated operation was actually performed on identified inputs.
- **Verified** — the execution record, outputs, and relevant consistency checks have been inspected.
- **Pending** — required input or work is not yet available.
- **Blocked** — the task cannot proceed reliably because required evidence, data, access, or decisions are missing or inconsistent.
- **Not applicable** — the gate does not apply to the task; record the reason.

Do not use **Verified** as a synonym for generated, plausible, or completed-looking. Verification requires inspectable evidence.

## Gate outcomes

For each applicable gate, record one outcome:

- **PASS** — the acceptance criteria are met with sufficient evidence.
- **CONDITIONAL** — the work is usable with a clearly stated limitation or unresolved non-critical item.
- **FAIL** — the acceptance criteria are not met and the work requires correction.
- **BLOCKED** — the gate cannot be assessed or passed with the available inputs.
- **N/A** — the gate is not relevant, with a reason.

A work-state describes what happened; a gate outcome describes whether the acceptance criteria were met. Do not conflate them.

## Universal gates

Apply these gates to every substantial task. Specialist gates extend them; they do not replace them.

### U1 — Task, scope, and output definition

Confirm the task type, intended output, audience, discipline, target venue where supplied, scope boundaries, and whether the user is asking for design, execution, verification, writing, or diagnosis.

**Acceptance:** the output type and scope are explicit or a reasonable assumption is stated.

### U2 — Input and source provenance

Identify the actual files, papers, records, datasets, manuscript version, reviewer comments, or other inputs used. Distinguish supplied evidence from background knowledge and inference.

**Acceptance:** every material input can be identified; missing or inaccessible inputs are disclosed.

### U3 — Method and module fit

Select a method and specialist module that match the task, discipline, evidence type, and research question. Do not force Kitchenham, PRISMA, SEGRESS, bibliometrics, a theoretical framework, CARS, or any other method where it does not fit.

**Acceptance:** the chosen method is justified and incompatible methods are not silently combined.

### U4 — Claim-to-evidence traceability

Check that factual, numerical, comparative, causal, novelty, gap, and completion claims are supported by the supplied or verified evidence. Label inference and uncertainty.

**Acceptance:** no material claim is presented as established without an adequate evidence basis.

### U5 — Output and internal consistency

Reconcile names, counts, dates, calculations, tables, figures, citations, methods, findings, and conclusions against the actual inputs and one another.

**Acceptance:** material discrepancies are resolved or explicitly reported.

### U6 — Final quality and limitation review

Apply the relevant quality standard, specialist compliance gate, self-review, and writing-quality gates. State unresolved limitations and do not overstate readiness or certainty.

**Acceptance:** all critical gates pass; conditional items and blockers remain visible.

## Module-to-gate coverage map

Every module family in the repository must be covered by at least one gate. Helper modules do not need duplicate gate files when a shared gate adequately controls their use.

| Module family or task | Required compliance control |
|---|---|
| All substantial tasks | This framework: U1–U6 |
| Manuscript sections, abstracts, methods, results, discussion, conclusions | standards/writing_quality_gates.md, q1_wos_readiness.md, self_review_protocol.md |
| Phrase libraries and Phrasebank protocol | standards/writing_quality_gates.md, phrases/phrasebank_usage_protocol.md |
| Rhetorical moves, including CARS, gap, novelty, and contribution framing | standards/writing_quality_gates.md; methodology/gap_validation.md where gap or novelty is claimed |
| Journal styles, discipline overlays, spelling, sentence, paragraph, and presentation notes | standards/writing_quality_gates.md |
| Anti-AI cadence, rhythm, transition, and humanisation modules | standards/writing_quality_gates.md |
| Research-gap identification and novelty positioning | methodology/gap_validation.md |
| Theoretical or conceptual framework selection and construction | methodology/theoretical_framework_compliance_gates.md |
| Single-paper extraction and analysis | workflows/research_article_analysis_compliance_gates.md |
| Multi-paper comparison and literature synthesis | workflows/literature_synthesis_compliance_gates.md |
| SLR, SMS, and tertiary studies | methodology/slr_compliance_gates.md |
| Bibliometric analysis and science mapping | methodology/bibliometric_compliance_gates.md |
| Manuscript diagnosis and Q1 readiness assessment | workflows/manuscript_diagnosis_compliance_gates.md, q1_wos_readiness.md |
| Reviewer responses and rebuttals | reviewer_response/compliance_gates.md |
| Paper structure and presentation outputs | standards/writing_quality_gates.md and the applicable genre-specific module |
| Source discovery, search strategy, and research-question design | research_intelligence/evidence_integrity_compliance_gates.md |
| Claim-to-source matching and evidence coverage | research_intelligence/evidence_integrity_compliance_gates.md; methodology/gap_validation.md when novelty is claimed |
| Statistical inference, quantitative reporting, and regression | methodology/statistical_compliance_gates.md |
| Machine-learning and computational model evaluation | methodology/statistical_compliance_gates.md; disciplines/engineering.md where relevant |
| Citation and bibliography integrity audits | workflows/citation_integrity_compliance_gates.md |
| Multi-perspective reviewer-panel simulations | workflows/reviewer_panel_compliance_gates.md; manuscript-diagnosis gates where a full diagnosis is requested |

## Application and reporting rules

1. Load this framework for every substantial academic task.
2. Load every specialist gate listed for the inferred task in the coverage map and runtime manifest.
3. Do not skip a gate because the requested output is short if it contains a material methodological or evidence claim.
4. For routine prose editing, apply the gates internally; do not burden the user with an unnecessary compliance table.
5. For research protocols, dataset analysis, systematic reviews, bibliometrics, manuscript diagnosis, reviewer responses, or explicit audit requests, provide a concise gate ledger.
6. If a critical gate is BLOCKED, do not present the affected stage as complete. Provide the safe work that can be completed and identify the missing input.
7. If a gate is CONDITIONAL, state the limitation and what would be needed to upgrade it to PASS.
8. A successful build or a well-formed document does not prove that a research method was executed correctly.

## Minimum gate ledger

| Gate | Outcome | Work state | Evidence or reason | Required action |
|---|---|---|---|---|
| Task and scope | | | | |
| Input provenance | | | | |
| Method and module fit | | | | |
| Claim-to-evidence traceability | | | | |
| Output consistency | | | | |
| Final quality review | | | | |

Specialist ledgers may replace this compact table when they provide more appropriate stage-level detail.
