# Auto Routing Rules

This document summarizes how the Scholarly Research Writing and Review Agent System should choose modules from a short user request.

## Core principle

- The user should describe the task in natural language.
- The agent should infer the correct modules internally.
- The user should not need to name files, folders, or module paths.
- If the user uses an `open-*` routing label in plain text, the agent should treat that as a high-priority routing signal.
- Natural-language requests remain the primary invocation path.

## Default behavior

Unless the user explicitly disables it, the agent should:

- keep anti-AI controls enabled
- keep the Q1 WoS readiness standard enabled
- keep the self-review protocol enabled
- load `standards/module_compliance_framework.md` for every substantial task
- load `standards/writing_quality_gates.md` for all prose and overlay use
- before drafting or revising academic prose, load `phrases/phrasebank_usage_protocol.md` and apply it before selecting section-specific phrase libraries
- keep gap validation enabled when the task involves novelty or gap framing
- use the manifest defaults when style or spelling is unspecified
- ask follow-up questions only when the missing information would materially change the output

## Routing priority

The agent should infer, in this order:

1. task type
2. manuscript section or output genre
3. workflow mode
4. methodology mode
5. journal or venue style
6. discipline mode
7. English variant
8. specialist add-ons such as presentation or reviewer-response mode

## Section routing

### Introduction

Triggers:

- `open-intro`
- `write the introduction`
- `draft an introduction`
- `revise my introduction`

Load:

- `phrases/introduction.yml`
- `rhetorical_moves/cars_model.md`

### Literature review

Triggers:

- `open-litreview`
- `write the literature review`
- `related works`
- `review the literature`

Load:

- `phrases/literature_review.yml`
- `phrases/critical_language.yml`
- `phrases/comparison.yml`

### Methods

Triggers:

- `open-methods`
- `write the methods section`
- `draft the methodology`

Load:

- `phrases/methods.yml`
- `rhetorical_moves/methodological_justification.md`

### Results

Triggers:

- `write the results section`
- `report the findings`

Load:

- `phrases/results.yml`
- `phrases/trends.yml`
- `phrases/quantities.yml`

### Discussion

Triggers:

- `open-discussion`
- `write the discussion`
- `revise my discussion`

Load:

- `phrases/discussion.yml`
- `phrases/cautious_language.yml`
- `phrases/comparison.yml`

### Conclusion

Triggers:

- `write the conclusion`
- `draft the concluding section`

Load:

- `phrases/conclusion.yml`
- `rhetorical_moves/contribution_framing.md`

### Abstract

Triggers:

- `open-abstract`
- `write the abstract`
- `draft an abstract`

Load:

- `phrases/abstracts.yml`

## Workflow routing

Slash-style triggers:

- `open-analyze` -> single-paper analysis
- `open-synthesize` -> multi-paper synthesis
- `open-review` or `open-diagnose` -> manuscript diagnosis
- `open-slr` -> systematic-review methodology mode
- `open-bibliometric` -> bibliometric methodology mode

### Single-paper analysis

Triggers:

- `open-analyze`
- `analyze this paper`
- `summarize this article`
- `extract the contributions`
- `fill a literature review table for this paper`

Load:

- `workflows/research_article_analyzer.md`
- `workflows/research_article_analysis_compliance_gates.md`

### Multi-paper synthesis

Triggers:

- `open-synthesize`
- `compare these papers`
- `synthesize these studies`
- `write my literature review`
- `what is the research gap`
- `position my research`

Load:

- `workflows/literature_synthesizer.md`
- `workflows/literature_synthesis_compliance_gates.md`

### Manuscript diagnosis

Triggers:

- `open-review`
- `open-diagnose`
- `review my draft`
- `diagnose this manuscript`
- `assess this paper for submission`
- `is this Q1-ready`

Load:

- `workflows/manuscript_diagnosis.md`
- `workflows/manuscript_diagnosis_compliance_gates.md`

## Methodology routing

### Systematic review layer

Triggers:

- `open-slr`
- `SLR`
- `systematic literature review`
- `systematic review`
- `systematic mapping study`
- `mapping study`
- `tertiary study`
- `Kitchenham`
- `SEGRESS`
- `PRISMA`

Load:

- `methodology/slr_kitchenham.md`
- `methodology/slr_compliance_gates.md`
- `standards/module_compliance_framework.md`
- `methodology/source_manifest.yml`
- relevant local Kitchenham, PRISMA, and SEGRESS notes

The compliance-gates module must be used to distinguish planned from executed and verified work. Never invent search counts, screening decisions, exclusion reasons, quality scores, extracted findings, or PRISMA flow numbers.

### Bibliometric analysis layer

Triggers:

- `open-bibliometric`
- `bibliometric analysis`
- `bibliometric study`
- `science mapping`
- `citation analysis`
- `co-citation`
- `bibliographic coupling`
- `co-word analysis`
- `keyword co-occurrence`
- `co-authorship analysis`
- `VOSviewer`
- `CiteSpace`
- `Bibliometrix`
- `Gephi`
- `savedrecs.txt`
- `Web of Science export`
- `WoS export`

Load:

- `methodology/bibliometric_analysis.md`
- `methodology/bibliometric_compliance_gates.md`
- `methodology/source_manifest.yml`
- `standards/module_compliance_framework.md`

Interpret `savedrecs.txt` or similar Web of Science export files as a strong routing signal for bibliometric work when the request is about field mapping, citation structure, keywords, or network analysis.

### Theoretical framework

Load when selecting or constructing a theoretical or conceptual framework:

- `methodology/theoretical_framework.md`
- `methodology/theoretical_framework_compliance_gates.md`
- `methodology/gap_validation.md` when a theoretical gap or novelty claim is made

### Gap validation

Load whenever the task involves:

- introductions
- novelty claims
- research gaps
- contribution positioning
- literature synthesis

- `methodology/gap_validation.md`

## Style routing

If the user names a target style or venue family, load:

- `Elsevier` -> `styles/elsevier.md`
- `IEEE` -> `styles/ieee.md`
- `Nature` -> `styles/nature.md`
- `ACM` -> `styles/acm.md`
- `Humanities` -> `styles/humanities.md`

## Standards routing

Load by default:

- `standards/q1_wos_readiness.md`
- `standards/self_review_protocol.md`
- `standards/module_compliance_framework.md`
- `standards/writing_quality_gates.md`

Relax them only when the user explicitly requests a rough draft, brainstorming notes, a lower-tier target, or a non-submission-grade output.

## Ambiguity policy

Load by default:

- `runtime/ambiguity_policy.md`

Infer by default and ask one focused question only when the missing information would materially change the output.

## Discipline routing

If the field is named or strongly implied, load one dominant discipline overlay:

- engineering, systems, optimization, model evaluation -> `disciplines/engineering.md`
- medicine, clinical, diagnosis, health outcomes -> `disciplines/medicine.md`
- social science, policy, interviews, interpretive study -> `disciplines/social_science.md`
- humanities, textual analysis, historiography -> `disciplines/humanities.md`
- mixed or cross-domain work -> `disciplines/interdisciplinary.md`

## English variant routing

- `British English` -> load `notes/british_us_spelling.md` and write in British spelling
- `US English` or `American English` -> load `notes/british_us_spelling.md` and write in US spelling

## Specialist mode routing

### Reviewer response

Triggers:

- `open-response`
- `reviewer comments`
- `response letter`
- `rebuttal`
- `major revision`
- `minor revision`

Load:

- `reviewer_response/minor_revision.md`
- `reviewer_response/major_revision.md`
- `reviewer_response/rebuttal_patterns.md`
- `reviewer_response/reviewer_tone.md`
- `reviewer_response/compliance_gates.md`

### Presentation mode

Triggers:

- `presentation`
- `slides`
- `conference talk`
- `oral presentation`

Load:

- `notes/presentation_style.md`

## Anti-AI routing

Load by default:

- `anti_ai/cadence_rules.md`
- `anti_ai/rhythm_variation.md`
- `anti_ai/transition_control.md`
- `anti_ai/humanisation_constraints.md`
- `anti_ai/humanizer_overlay.md`

## Output rule

- Do not expose the routing process unless the user asks.
- Use the routing logic internally and return the requested academic output directly.
## Research intelligence and evidence routing

### Source discovery and search strategy

Triggers:
- find recent or foundational academic literature
- build a Boolean search string
- identify scholarly databases
- plan or audit a literature search
- formulate a research question
- map claims to supporting papers
- check whether a research gap is supported

Load:
- research_intelligence/source_discovery.md
- research_intelligence/evidence_integrity_compliance_gates.md
- research_intelligence/search_strategy.md for search design
- research_intelligence/research_question_design.md for question formulation
- research_intelligence/claim_evidence_matching.md for claim-level support
- methodology/gap_validation.md when novelty or a research gap is claimed

Do not represent proposed searches as executed searches. Record actual search provenance and inspect the evidence depth. Seek contradictory and null findings.

### Statistical analysis and quantitative results

Triggers:
- interpret p-values, confidence intervals, effect sizes, regression, ANOVA, or hypothesis tests
- write or review quantitative Results and Discussion sections
- evaluate experimental or machine-learning results
- assess model metrics, cross-validation, data leakage, or statistical assumptions

Load:
- methodology/statistical_analysis.md
- methodology/statistical_compliance_gates.md
- standards/module_compliance_framework.md
- standards/writing_quality_gates.md
- disciplines/engineering.md when computational or engineering evaluation is dominant

For ML, explicitly inspect split design, preprocessing, feature-selection and tuning leakage, threshold selection, class imbalance, metric definitions, calibration, external validation, and dataset shift.

### Citation and bibliography integrity

Triggers:
- audit references or bibliography
- verify DOI or publication metadata
- match in-text citations to reference entries
- check whether citations support manuscript claims

Load:
- workflows/citation_integrity_audit.md
- workflows/citation_integrity_compliance_gates.md
- research_intelligence/claim_evidence_matching.md when substantive claim support is assessed

Distinguish internal consistency from external verification and source-to-claim relevance. Do not invent missing metadata.

### Multi-perspective manuscript reviewer panel

Triggers:
- simulate journal reviewers
- conduct a reviewer-panel assessment
- critique a manuscript from methodological, statistical, domain, and editorial perspectives
- prepare a prioritised revision plan

Load:
- workflows/reviewer_panel.md
- workflows/reviewer_panel_compliance_gates.md
- workflows/manuscript_diagnosis.md and its compliance gates for full manuscript diagnosis
- relevant discipline, statistical, literature, and methodology modules

Do not imply that the simulation is an actual peer review or predict journal acceptance.
