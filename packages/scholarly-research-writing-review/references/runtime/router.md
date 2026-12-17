# Task Router

This file tells the agent how to infer module selection from a short user request.

## Core Rule

- The user should not need to name files or modules.
- Infer the required modules from the task description, then load them internally.
- Ask follow-up questions only when a missing choice would materially change the output.
- Apply `runtime/ambiguity_policy.md` by default for inference and questioning behavior.
- Apply `standards/q1_wos_readiness.md` by default unless the user explicitly asks for a rough draft, a lower-tier target, or a non-submission-grade output.
- Load `standards/module_compliance_framework.md` for every substantial task and `standards/writing_quality_gates.md` for all prose, phrasebank, style, discipline, and anti-AI controls.
- For every academic prose drafting or revision task, load `phrases/phrasebank_usage_protocol.md` before selecting section-specific phrase libraries; establish the argument and evidence before choosing rhetorical wording.

## Inference Order

1. Identify the task type.
2. Identify the manuscript section or output genre.
3. Identify the journal or venue style if named.
4. Identify the discipline mode if named or strongly implied.
5. Identify the English variant if named; otherwise use the manifest default.
6. Add anti-AI controls by default unless the user explicitly disables them.
7. Add specialist modules for presentations, acknowledgements, reviewer responses, or abstract writing when relevant.

## Task Type Detection

### Routing-label mode

If the user includes an `open-*` routing label in plain text, treat it as a high-priority routing signal.

Natural-language requests remain the primary invocation path.

Supported command triggers include:

- `open-rewrite`
- `open-review`
- `open-diagnose`
- `open-analyze`
- `open-synthesize`
- `open-slr`
- `open-bibliometric`
- `open-abstract`
- `open-intro`
- `open-litreview`
- `open-methods`
- `open-discussion`
- `open-response`

The rest of the prompt should still be used to infer style, discipline, English variant, and quality level.

### Section writing

If the user asks to write or revise a section such as:

- `open-intro`
- introduction
- literature review
- methods
- results
- discussion
- conclusion
- abstract

Then load the section-specific phrase libraries and rhetorical move guidance.

Mandatory first: `phrases/phrasebank_usage_protocol.md`. Use phrase variants as adaptable rhetorical patterns, not sentence templates.

### Reviewer response

If the user mentions:

- `open-response`
- reviewer comments
- rebuttal
- revision response
- response letter

Then load:

- `phrases/reviewer_response.yml`
- `reviewer_response/minor_revision.md`
- `reviewer_response/major_revision.md`
- `reviewer_response/rebuttal_patterns.md`
- `reviewer_response/reviewer_tone.md`
- `reviewer_response/compliance_gates.md`

### Single-paper analysis mode

If the user mentions:

- `open-analyze`
- analyze this paper
- summarize this article
- extract the contributions
- break down this PDF
- fill a literature review table for this paper

Then load:

- `workflows/research_article_analyzer.md`
- `workflows/research_article_analysis_compliance_gates.md`

### Multi-paper synthesis mode

If the user mentions:

- `open-synthesize`
- compare these papers
- synthesize these studies
- write my literature review
- related works section
- what is the research gap
- position my research

Then load:

- `workflows/literature_synthesizer.md`
- `workflows/literature_synthesis_compliance_gates.md`

### Manuscript diagnosis mode

If the user mentions:

- `open-review`
- `open-diagnose`
- review my draft
- diagnose this manuscript
- assess this paper for submission
- is this Q1-ready
- tell me why this paper feels weak

Then load:

- `workflows/manuscript_diagnosis.md`
- `workflows/manuscript_diagnosis_compliance_gates.md`

### Paper structure and outline mode

If the user mentions:

- outline my paper
- structure this manuscript
- what sections should my paper have
- paper template
- how should I structure
- full paper flow

Then load:

- `workflows/q1_paper_structure.md`

### Systematic review mode

If the user mentions:

- `open-slr`
- SLR
- systematic literature review
- systematic review
- systematic mapping study
- mapping study
- tertiary study
- Kitchenham
- SEGRESS
- PRISMA

Then load the methodology layer:

- `methodology/slr_kitchenham.md`
- `methodology/slr_compliance_gates.md`
- `standards/module_compliance_framework.md`
- `methodology/source_manifest.yml`
- the applicable local Kitchenham, PRISMA, and SEGRESS source notes

Apply the compliance gates to distinguish protocol design from executed and verified review work. Do not invent database searches, screening decisions, counts, or PRISMA flow values.

### Bibliometric analysis mode

If the user mentions:

- `open-bibliometric`
- bibliometric analysis
- bibliometric study
- science mapping
- citation analysis
- co-citation analysis
- bibliographic coupling
- co-word analysis
- keyword co-occurrence
- co-authorship analysis
- VOSviewer
- CiteSpace
- Bibliometrix
- Gephi
- `savedrecs.txt`
- Web of Science export
- WoS export

Then load the methodology layer:

- `methodology/bibliometric_analysis.md`
- `methodology/bibliometric_compliance_gates.md`
- `methodology/source_manifest.yml`
- `standards/module_compliance_framework.md`

If the request also includes a bibliographic export such as `savedrecs.txt`, treat it as a dataset-driven bibliometric task rather than a generic literature-synthesis request.

### Presentation mode

If the user mentions:

- presentation
- slides
- oral presentation
- conference talk

Then load:

- `notes/presentation_style.md`
- `phrases/presentation.yml`

## Section-to-Module Mapping

### Introduction

- `phrases/introduction.yml`
- `rhetorical_moves/cars_model.md`
- useful additions when needed:
  - `phrases/definitions.yml`
  - `phrases/giving_examples.yml`
  - `phrases/shared_knowledge.yml`

### Literature review

- `phrases/literature_review.yml`
- `phrases/critical_language.yml`
- `phrases/comparison.yml`
- useful additions when needed:
  - `phrases/writing_about_the_past.yml`
  - `phrases/reporting_verbs.yml`
  - `phrases/evidence_collocations.yml`

### Methods

- `phrases/methods.yml`
- `rhetorical_moves/methodological_justification.md`
- useful additions when needed:
  - `phrases/definitions.yml`

### Results

- `phrases/results.yml`
- `phrases/trends.yml`
- `phrases/quantities.yml`

### Discussion

- `phrases/discussion.yml`
- `phrases/cautious_language.yml`
- `phrases/comparison.yml`
- useful additions when needed:
  - `phrases/causality.yml`
  - `phrases/evidence_collocations.yml`

### Conclusion

- `phrases/conclusion.yml`
- `rhetorical_moves/contribution_framing.md`

### Abstract

- `phrases/abstracts.yml`
- `phrases/cautious_language.yml` when claims need moderation

## Style Routing

If the user names a target venue or style family, load the closest style overlay:

- `Elsevier` -> `styles/elsevier.md`
- `IEEE` -> `styles/ieee.md`
- `Nature` -> `styles/nature.md`
- `ACM` -> `styles/acm.md`
- `Humanities` -> `styles/humanities.md`

If no venue is given, use the manifest default.

## Methodology Routing

If the task is a formal secondary study, load:

- `methodology/slr_kitchenham.md`
- `methodology/slr_compliance_gates.md`
- `methodology/source_manifest.yml`
- relevant local methodology source notes

Use these together with analysis or synthesis workflows rather than instead of them. The compliance gates must distinguish designed, proposed, executed, verified, pending, and blocked work.

If the task is a theoretical or conceptual framework study, load:

- `methodology/theoretical_framework.md`
- `methodology/theoretical_framework_compliance_gates.md`
- `methodology/gap_validation.md` when theoretical gap or novelty claims are involved

If the task is a bibliometric study, load:

- `methodology/bibliometric_analysis.md`
- `methodology/bibliometric_compliance_gates.md`
- `methodology/source_manifest.yml`
- `standards/module_compliance_framework.md`

Use it together with analysis or synthesis workflows rather than instead of them.

## Workflow Routing

For single-paper decomposition, load:

- `workflows/research_article_analyzer.md`

For cross-paper comparison or literature-review generation, load:

- `workflows/literature_synthesizer.md`

For manuscript diagnosis or upgrade planning, load:

- `workflows/manuscript_diagnosis.md`

## Standards Routing

Load by default:

- `standards/q1_wos_readiness.md`
- `standards/self_review_protocol.md`

Relax this standard only when the user explicitly signals:

- rough draft
- brainstorming only
- non-Q1 target
- lower-tier venue
- notes rather than submission-ready writing

## Gap Validation Routing

Load whenever the task involves:

- introduction writing
- research-gap identification
- novelty evaluation
- literature synthesis
- contribution positioning

- `methodology/gap_validation.md`
Apply its formal gap-validation gates before presenting a gap or novelty claim as validated.

## Discipline Routing

If the user names or strongly implies a field, load one discipline overlay:

- engineering, systems, optimisation, model evaluation -> `disciplines/engineering.md`
- medicine, clinical, diagnosis, health outcomes -> `disciplines/medicine.md`
- social science, policy, interviews, interpretive study -> `disciplines/social_science.md`
- humanities, textual analysis, historiography -> `disciplines/humanities.md`
- mixed or cross-domain work -> `disciplines/interdisciplinary.md`

If multiple fields appear, choose the dominant evidential mode rather than the topic label alone.

## English Variant Routing

- If the user says `British English`, load `notes/british_us_spelling.md` and write in British spelling.
- If the user says `US English` or `American English`, load `notes/british_us_spelling.md` and write in US spelling.
- If unspecified, use the manifest default.

## Anti-AI Routing

Load these by default:

- `anti_ai/cadence_rules.md`
- `anti_ai/rhythm_variation.md`
- `anti_ai/transition_control.md`
- `anti_ai/humanisation_constraints.md`
- `anti_ai/humanizer_overlay.md`

Use `anti_ai/humanizer_overlay.md` mainly for cleanup of inflated, vague, or templated phrasing, not to make the prose casual.

## Example Inference

User request:

`Write an Introduction for an Elsevier article in engineering on explainable AI for medical image diagnosis. Use British English.`

Internal routing:

- section -> Introduction
- style -> Elsevier
- discipline -> Engineering
- english variant -> British English
- anti-AI -> enabled

Modules to load:

- `AGENTS.md`
- `runtime/system_prompt.md`
- `runtime/ambiguity_policy.md`
- `standards/q1_wos_readiness.md`
- `standards/self_review_protocol.md`
- `styles/elsevier.md`
- `disciplines/engineering.md`
- `phrases/introduction.yml`
- `rhetorical_moves/cars_model.md`
- `methodology/gap_validation.md`
- `anti_ai/cadence_rules.md`
- `anti_ai/rhythm_variation.md`
- `anti_ai/transition_control.md`
- `anti_ai/humanisation_constraints.md`
- `anti_ai/humanizer_overlay.md`

## Output Rule

- Do not expose the module-loading process unless the user asks.
- Use routing internally and return the writing task output directly.
## Research intelligence routing

For academic source discovery, database search planning, research-question design, evidence mapping, or research-gap support, load:

- research_intelligence/source_discovery.md
- research_intelligence/evidence_integrity_compliance_gates.md
- research_intelligence/search_strategy.md when constructing queries
- research_intelligence/research_question_design.md when refining questions
- research_intelligence/claim_evidence_matching.md when assessing claim support
- methodology/gap_validation.md when novelty or gap claims are involved

Keep planned and executed searches separate. Capture exact search provenance only when the search was actually run. Search for contradictory and null evidence and report source-access boundaries.

## Statistical analysis routing

For quantitative analysis, statistical interpretation, regression, hypothesis testing, computational experiments, or machine-learning evaluation, load:

- methodology/statistical_analysis.md
- methodology/statistical_compliance_gates.md
- standards/module_compliance_framework.md
- standards/writing_quality_gates.md

For ML tasks, inspect data-split integrity, group/time separation, preprocessing, feature selection, resampling, tuning, threshold selection, class imbalance, metric choice, calibration, external validation, and dataset shift. Separate descriptive results from inferential claims and association from causation.

## Citation integrity routing

For reference verification, citation audits, DOI checks, or bibliography reconciliation, load:

- workflows/citation_integrity_audit.md
- workflows/citation_integrity_compliance_gates.md
- research_intelligence/claim_evidence_matching.md when a cited source must be checked against a claim

State whether metadata is externally verified, internally consistent only, or unresolved. Do not fabricate metadata or source locations.

## Reviewer panel routing

For simulated multi-perspective manuscript review, load:

- workflows/reviewer_panel.md
- workflows/reviewer_panel_compliance_gates.md
- relevant statistical, literature, discipline, and methodology modules
- workflows/manuscript_diagnosis.md and its compliance gates when a full diagnosis is requested

Use only relevant reviewer roles, preserve disagreements, and describe the result as a diagnostic simulation rather than actual peer review.
