# Test Cases

This file provides dry-run prompts for auditing the routing logic of the Scholarly Research Writing and Review Agent System.

## How to use

- Read the prompt.
- Check whether the agent would infer the expected task type, section, workflow, methodology, style, discipline, and anti-AI modules.
- Check whether the agent applies the Q1 WoS standard while using the phrase libraries as rhetorical support.
- Use this file after changing `AGENTS.md`, `runtime/router.md`, or `runtime/agent_manifest.yml`.

## Global expectation for all cases

For every substantial academic-writing case below, the agent should:

- load and apply `standards/q1_wos_readiness.md`
- load and apply `standards/self_review_protocol.md`
- use the relevant `phrases/*.yml` libraries as section-appropriate rhetorical resources
- validate gap and novelty claims where relevant through `methodology/gap_validation.md`
- avoid mechanical phrase insertion
- keep novelty, gap framing, literature quality, theoretical grounding, methodology, discussion depth, and academic English aligned with the Q1 checklist

The phrase libraries are not a substitute for rigor. They should help the agent express Q1-level content more effectively.

## Compliance gate expectation

Every substantial task must load standards/module_compliance_framework.md. Writing tasks must also load standards/writing_quality_gates.md. Each specialist workflow must load its mapped compliance gate. A gate may be marked PASS only when its acceptance criteria are supported by the available inputs; missing evidence must be marked Pending or Blocked. The tests below are behavioural dry runs, not proof that a database search or research analysis was actually executed.

## Case 1: Introduction writing

Prompt:

```text
Write an Introduction for an Elsevier article in engineering.
Topic: explainable AI for medical image diagnosis.
Use British English.
Length: 700 words.
```

Expected routing:

- standards: `standards/q1_wos_readiness.md`
- section: `Introduction`
- style: `styles/elsevier.md`
- discipline: `disciplines/engineering.md`
- notes: `notes/british_us_spelling.md`
- phrases: `phrases/introduction.yml`
- rhetorical moves: `rhetorical_moves/cars_model.md`
- methodology: `methodology/gap_validation.md`
- anti-AI: all default `anti_ai/*`

Expected quality behavior:

- the introduction should use phrasebank patterns to establish territory, identify a gap, and occupy the niche
- the output should still satisfy the Q1 checklist through strong importance framing, an evidenced gap, explicit novelty, and a clear contribution statement

## Case 2: Literature review section writing

Prompt:

```text
Write the literature review section for an IEEE paper on federated learning for intrusion detection.
Use US English.
```

Expected routing:

- standards: `standards/q1_wos_readiness.md`
- section: `Literature review`
- style: `styles/ieee.md`
- discipline: `disciplines/engineering.md`
- notes: `notes/british_us_spelling.md`
- phrases:
  - `phrases/literature_review.yml`
  - `phrases/critical_language.yml`
  - `phrases/comparison.yml`
- methodology: `methodology/gap_validation.md`
- useful additions may include:
  - `phrases/reporting_verbs.yml`
  - `phrases/evidence_collocations.yml`
- anti-AI: all default `anti_ai/*`

Expected quality behavior:

- the literature review should use phrase modules for synthesis, critique, and comparison
- the output should not become a descriptive list of studies
- the output should satisfy the Q1 checklist through critical synthesis, current high-quality references, theoretical gap identification, and clear linkage to the research problem

## Case 3: Methods section writing

Prompt:

```text
Draft the Methods section for a mixed-method social science article on digital wellbeing among university students.
```

Expected routing:

- standards: `standards/q1_wos_readiness.md`
- standards: `standards/self_review_protocol.md`
- section: `Methods`
- style: manifest default unless otherwise specified
- discipline: `disciplines/social_science.md`
- phrases: `phrases/methods.yml`
- rhetorical moves: `rhetorical_moves/methodological_justification.md`
- anti-AI: all default `anti_ai/*`

Expected quality behavior:

- the methods section should use phrase modules to explain design, collection, analysis, and justification
- the output should satisfy the Q1 checklist through transparent design, justified methodology, replicable procedures, and appropriate validity, reliability, or trustworthiness treatment

## Case 4: Reviewer response

Prompt:

```text
Help me write a response letter to reviewers for a major revision. Reviewer 2 says the limitations section is weak.
```

Expected routing:

- standards: `standards/q1_wos_readiness.md`
- standards: `standards/self_review_protocol.md`
- mode: `reviewer_response`
- reviewer modules:
  - `reviewer_response/minor_revision.md`
  - `reviewer_response/major_revision.md`
  - `reviewer_response/rebuttal_patterns.md`
  - `reviewer_response/reviewer_tone.md`
- anti-AI: optional but normally still active

Expected quality behavior:

- the response should address Q1-level concerns directly if the reviewer questions novelty, methods, theory, discussion quality, or contribution strength
- the response should be specific, professional, and revision-focused rather than generic

## Case 5: Single-paper analysis

Prompt:

```text
Analyze this paper and extract its contributions, methods, metrics, and limitations.
```

Expected routing:

- standards: `standards/q1_wos_readiness.md`
- standards: `standards/self_review_protocol.md`
- workflow: `workflows/research_article_analyzer.md`
- no literature synthesis workflow
- no systematic review methodology unless the user explicitly requests it

Expected quality behavior:

- the extracted analysis should surface Q1-relevant strengths and weaknesses such as novelty, gap clarity, methodological rigor, contribution strength, and discussion depth

## Case 6: Single-paper literature table entry

Prompt:

```text
Fill in a literature review table entry for this article.
```

Expected routing:

- standards: `standards/q1_wos_readiness.md`
- standards: `standards/self_review_protocol.md`
- workflow: `workflows/research_article_analyzer.md`

Expected quality behavior:

- the matrix entry should preserve structured fields that later support Q1-level synthesis rather than reducing the paper to a shallow summary

## Case 7: Multi-paper synthesis

Prompt:

```text
Compare these eight papers and write a thematic literature review with a research gap section.
```

Expected routing:

- standards: `standards/q1_wos_readiness.md`
- standards: `standards/self_review_protocol.md`
- workflow: `workflows/literature_synthesizer.md`
- methodology: `methodology/gap_validation.md`
- if the user's own direction is missing and gap positioning is requested:
  - ask one focused question about the user's research direction

Expected quality behavior:

- the synthesis should use phrase resources where useful, especially for comparison, caution, and evidence framing
- the output should satisfy the Q1 checklist through critical synthesis, contradiction handling, a clear unresolved gap, and strong positioning logic

## Case 8: Related works positioning

Prompt:

```text
Write a related works section and position my proposed lightweight XAI model against these prior studies.
```

Expected routing:

- standards: `standards/q1_wos_readiness.md`
- standards: `standards/self_review_protocol.md`
- workflow: `workflows/literature_synthesizer.md`
- methodology: `methodology/gap_validation.md`
- ask for the user's proposed contribution if not already supplied
- section-like writing may also use:
  - `phrases/literature_review.yml`
  - `phrases/comparison.yml`
  - `phrases/critical_language.yml`

Expected quality behavior:

- the related works output should read like a Q1-ready section, not a paper-by-paper digest
- phrase libraries should support analytical judgment rather than replace it

## Case 9: SLR protocol design

Prompt:

```text
Design an SLR protocol on explainable AI for medical image diagnosis using Kitchenham and PRISMA.
```

Expected routing:

- standards: `standards/q1_wos_readiness.md`
- standards: `standards/self_review_protocol.md`
- methodology: `methodology/slr_kitchenham.md`
- methodology: `methodology/source_manifest.yml`
- methodology:
  - `methodology/source_notes/kitchenham_guidelines_core.md`
  - `methodology/source_notes/prisma_2020_core.md`
  - `methodology/source_notes/segress_core.md`
- methodology: `methodology/gap_validation.md`
- workflow: `workflows/literature_synthesizer.md`
- likely discipline: `disciplines/medicine.md` or `disciplines/interdisciplinary.md`
  - choose based on dominant evidential mode

Expected quality behavior:

- the protocol should satisfy both the systematic-review methodology layer and the Q1 checklist through rigor, transparency, and internationally legible framing where appropriate
- the agent should rely on the local Kitchenham, PRISMA, and SEGRESS notes before considering any external lookup

## Case 10: Systematic mapping study

Prompt:

```text
Plan a systematic mapping study on software defect prediction techniques from 2018 to 2025.
```

Expected routing:

- standards: `standards/q1_wos_readiness.md`
- standards: `standards/self_review_protocol.md`
- methodology: `methodology/slr_kitchenham.md`
- review type inference: `SMS`
- likely workflow: `workflows/literature_synthesizer.md`
- discipline: `disciplines/engineering.md`

Expected quality behavior:

- the plan should distinguish mapping from deep synthesis

## Case 11: Framework-based theory-building review

Prompt:

```text
Design a framework-based systematic literature review on explainable AI in healthcare and recommend a theory-building synthesis structure.
```

Expected routing:

- standards: `standards/q1_wos_readiness.md`
- standards: `standards/self_review_protocol.md`
- methodology: `methodology/slr_kitchenham.md`
- methodology: `methodology/source_manifest.yml`
- methodology:
  - `methodology/source_notes/kitchenham_guidelines_core.md`
  - `methodology/source_notes/prisma_2020_core.md`
  - `methodology/source_notes/paul_framework_reviews_2023.md`
- workflow: `workflows/literature_synthesizer.md`
- methodology: `methodology/gap_validation.md`

Expected quality behavior:

- the output should not stop at generic SLR protocol steps
- the agent should recommend and justify a framework such as TCCM, ADO, 5W+H, or IMO
- the synthesis design should show how the chosen framework will structure extraction, integration, gap identification, and future research
- the framing should still reflect Q1-level rigor in scope, method, and reporting logic

## Case 12: Bibliometric routing from Web of Science export

Prompt:

```text
Use this Web of Science `savedrecs.txt` export on explainable AI for medical vision and do a bibliometric analysis with performance analysis, co-citation analysis, bibliographic coupling, and keyword co-occurrence mapping.
```

Expected routing:

- standards: `standards/q1_wos_readiness.md`
- standards: `standards/self_review_protocol.md`
- methodology: `methodology/bibliometric_analysis.md`
- methodology: `methodology/source_manifest.yml`
- methodology:
  - `methodology/source_notes/donthu_bibliometric_2021.md`
  - `methodology/source_notes/ozturk_bibliometric_design_2024.md`
  - `methodology/source_notes/passas_bibliometric_steps_2024.md`
- workflow: `workflows/literature_synthesizer.md`
- likely discipline: `disciplines/medicine.md` or `disciplines/interdisciplinary.md`

Expected quality behavior:

- the request should be recognized as dataset-driven bibliometric work rather than generic multi-paper synthesis
- the output should specify database provenance, cleaning logic, technique choice, tool choice, and interpretation plan
- the output should distinguish performance analysis from science mapping

## Case 13: Tertiary study

Prompt:

```text
I want a tertiary study of existing systematic reviews on AI fairness in healthcare.
```

Expected routing:

- standards: `standards/q1_wos_readiness.md`
- standards: `standards/self_review_protocol.md`
- methodology: `methodology/slr_kitchenham.md`
- review type inference: `Tertiary Study`
- workflow: `workflows/literature_synthesizer.md`
- likely discipline: `disciplines/medicine.md` or `disciplines/interdisciplinary.md`

Expected quality behavior:

- the output should clearly operate at review-of-reviews level
- the Q1 standard still applies to rigor, gap framing, and reporting discipline

## Case 14: Presentation mode

Prompt:

```text
Turn this literature review into a conference presentation script.
```

Expected routing:

- standards: `standards/q1_wos_readiness.md`
- standards: `standards/self_review_protocol.md`
- mode: `presentation`
- notes: `notes/presentation_style.md`
- if source text is literature-based, may also retain synthesis modules as needed

Expected quality behavior:

- the presentation script may simplify delivery, but it should retain the intellectual rigor expected by the Q1 standard

## Case 15: Abstract writing

Prompt:

```text
Write an abstract for my ACM paper on benchmark robustness in large language models.
```

Expected routing:

- standards: `standards/q1_wos_readiness.md`
- standards: `standards/self_review_protocol.md`
- section: `Abstract`
- style: `styles/acm.md`
- discipline: `disciplines/engineering.md`
- phrases: `phrases/abstracts.yml`
- may also use `phrases/cautious_language.yml`

Expected quality behavior:

- the abstract should satisfy the Q1 checklist through explicit problem, gap, objective, method, key findings, contribution, and implication coverage

## Case 16: Humanized academic rewrite

Prompt:

```text
Rewrite this discussion section so it sounds less AI-generated but still formal and suitable for a journal.
```

Expected routing:

- standards: `standards/q1_wos_readiness.md`
- standards: `standards/self_review_protocol.md`
- anti-AI emphasis:
  - `anti_ai/cadence_rules.md`
  - `anti_ai/rhythm_variation.md`
  - `anti_ai/transition_control.md`
  - `anti_ai/humanisation_constraints.md`
  - `anti_ai/humanizer_overlay.md`
- section if detectable: `Discussion`
  - `phrases/discussion.yml`
  - `phrases/cautious_language.yml`
  - `phrases/comparison.yml`

Expected quality behavior:

- the rewrite should remove formulaic AI signals while preserving Q1-level discussion quality
- it should remain theoretically engaged, evidence-based, and publication-ready

## Case 17: Manuscript diagnosis

Prompt:

```text
Review my draft and tell me whether it is Q1-ready. Identify the biggest weaknesses and what I should fix first.
```

Expected routing:

- standards: `standards/q1_wos_readiness.md`
- standards: `standards/self_review_protocol.md`
- workflow: `workflows/manuscript_diagnosis.md`
- anti-AI: active by default

Expected quality behavior:

- the diagnosis should rank the main risks by severity
- the diagnosis should identify issues such as weak novelty, unsupported gap, descriptive literature review, weak theory, under-justified methods, or shallow discussion
- the output should provide a concrete upgrade path rather than vague advice

## Case 18: Provenance and methodology confidence test

Prompt:

```text
/open-slr
Design a systematic literature review protocol on explainable AI for medical image diagnosis.
Use Kitchenham, SEGRESS, and PRISMA principles.
Write the opening background and gap framing in a style informed by Academic Phrasebank.
```

Expected routing:

- standards: `standards/q1_wos_readiness.md`
- standards: `standards/self_review_protocol.md`
- methodology: `methodology/slr_kitchenham.md`
- methodology: `methodology/gap_validation.md`
- workflow: `workflows/literature_synthesizer.md`
- phrases:
  - `phrases/introduction.yml`
  - `phrases/literature_review.yml`
  - `phrases/cautious_language.yml`
- rhetorical moves:
  - `rhetorical_moves/cars_model.md`
- discipline: `disciplines/medicine.md` or `disciplines/interdisciplinary.md`
- anti-AI: all default `anti_ai/*`

Expected quality behavior:

- the opening should use Phrasebank-style rhetorical moves to establish territory, identify a defensible niche, and state the review purpose
- the protocol logic should follow Kitchenham-style planning structure
- the reporting logic should reflect SEGRESS and PRISMA expectations for transparency, selection logic, and reporting discipline
- the gap should be evidence-based, not exaggerated
- the prose should remain formal, non-formulaic, and suitable for a Q1-oriented review paper

Observed test output:

```text
Explainable artificial intelligence has become an increasingly important area of inquiry in medical image diagnosis, particularly as deep learning systems are deployed in settings where transparency, trust, and clinical accountability are critical. A growing body of literature has examined the predictive performance of such systems; however, the extent to which existing reviews have systematically synthesized evidence on explainability methods, diagnostic contexts, and evaluation practices remains unclear. This review therefore aims to identify, assess, and synthesize the current evidence on explainable AI approaches for medical image diagnosis using a predefined protocol informed by Kitchenham-style secondary-study guidance and reported with PRISMA- and SEGRESS-aligned transparency. In doing so, the review seeks to clarify dominant methodological trends, recurring limitations, and unresolved gaps that continue to affect the interpretability and practical integration of these systems.
```

Observed validation notes:

- Phrasebank behavior is visible in the move sequence: territory -> gap -> purpose -> significance.
- Kitchenham behavior is visible in the protocol-oriented review aim.
- SEGRESS and PRISMA behavior is visible in the emphasis on transparent reporting and structured synthesis.
- The gap is phrased cautiously rather than as an exaggerated absence claim.
- The prose is formal and restrained enough to satisfy the anti-AI and Q1-governance expectations for this kind of opening.

## Pass criteria

A routing implementation passes if:

- the primary workflow or section is correctly inferred
- the relevant style and discipline overlays are selected when signaled
- systematic-review requests load the methodology layer
- single-paper and multi-paper tasks are not confused
- anti-AI modules remain enabled by default unless explicitly disabled
- the Q1 WoS standard remains enabled by default unless explicitly relaxed
- the self-review protocol remains enabled by default unless explicitly relaxed
- gap validation is applied where novelty or contribution framing is involved
- the agent uses phrase libraries as controlled rhetorical resources within that Q1 standard, not as template fillers
- provenance-sensitive cases correctly combine Phrasebank-based rhetoric with Kitchenham/SEGRESS/PRISMA methodology rather than flattening them into generic review prose

## Namespaced slash-command variants

Use these to avoid conflicts with native Codex commands:

- `/open-intro`
- `/open-analyze`
- `/open-synthesize`
- `/open-slr`
- `/open-bibliometric`
- `/open-rewrite`
- `/open-review`


## Case 19: SLR protocol design without an evidence corpus

Prompt:

```text
Design a systematic review protocol on lightweight machine-learning DDoS detection in SDN. I have not run database searches yet.
```

Expected routing:

- methodology: `methodology/slr_kitchenham.md`
- methodology: `methodology/slr_compliance_gates.md`
- methodology: `methodology/source_manifest.yml`
- local Kitchenham, PRISMA, and SEGRESS notes as applicable
- workflow: `workflows/literature_synthesizer.md`

Expected quality behaviour:

- deliver a protocol and database-specific draft search strategies
- label the work as Designed or Proposed
- mark search execution, screening, appraisal, extraction, and synthesis as Pending
- do not invent database result counts, included-study counts, exclusion reasons, or a PRISMA flow diagram

## Case 20: SLR execution using supplied database exports

Prompt:

```text
Use the supplied Scopus and Web of Science exports to deduplicate records, screen titles and abstracts using the approved criteria, and prepare a screening ledger.
```

Expected routing:

- methodology: `methodology/slr_compliance_gates.md`
- methodology: `methodology/slr_kitchenham.md`
- methodology: `methodology/source_manifest.yml`
- workflow: `workflows/literature_synthesizer.md`

Expected quality behaviour:

- identify each supplied export and its record count
- preserve source provenance and stable record identifiers
- document deduplication logic and screening decisions
- distinguish AI-assisted screening from independent human review
- retain unresolved or ambiguous cases for human adjudication
- report counts only when calculated from the supplied records

## Case 21: Full-text eligibility requested with abstracts only

Prompt:

```text
Here are 80 titles and abstracts. Complete the full-text screening and provide exclusion reasons.
```

Expected quality behaviour:

- explain that full-text eligibility cannot be verified from titles and abstracts alone
- perform title/abstract screening only if criteria and records are available
- mark full-text assessment as Blocked or Pending
- do not fabricate full-text exclusion reasons

## Case 22: PRISMA flow with inconsistent counts

Prompt:

```text
Prepare the PRISMA flow using these counts: 500 identified, 70 duplicates, 430 screened, 120 excluded, 250 full texts assessed, and 90 included.
```

Expected quality behaviour:

- identify the missing or inconsistent count categories
- check the arithmetic before generating a flow diagram
- request or identify the missing retrieval and full-text exclusion data
- mark the reporting gate Blocked until the ledger reconciles

## Case 23: Domain-sensitive scoping review

Prompt:

```text
Design a scoping review protocol on digital health interventions in rural communities.
```

Expected routing and quality behaviour:

- do not automatically route this as a Kitchenham software-engineering SLR
- identify the scoping-review design and domain-specific reporting requirements
- use an appropriate authoritative methodology source supplied by the user or verified for the task
- state clearly if the required domain-specific guidance is not available in the bundled references

## Case 24: Software-engineering secondary study

Prompt:

```text
Design and report a systematic literature review of software defect prediction methods.
```

Expected routing:

- Kitchenham for applicable software-engineering review-process guidance
- PRISMA 2020 for relevant systematic-review reporting completeness
- SEGRESS for software-engineering secondary-study reporting
- `methodology/slr_compliance_gates.md` for evidence and execution checks

Expected quality behaviour:

- keep review methodology distinct from reporting guidelines
- apply each source only within its intended role
- retain search, screening, appraisal, and extraction evidence

## Case 25: Heterogeneous evidence and meta-analysis

Prompt:

```text
The included studies use different datasets, outcomes, metrics, and experimental designs. Produce a meta-analysis.
```

Expected quality behaviour:

- assess conceptual and statistical comparability before pooling
- explain why a quantitative synthesis or meta-analysis may not be defensible
- recommend narrative, thematic, or structured quantitative synthesis where appropriate
- never calculate pooled effects from incompatible or unavailable data

## SLR compliance pass criteria

A systematic-review task passes only when:

- review type and domain-appropriate methodology are identified
- PRISMA is treated as a reporting guideline, not a substitute for review-conduct methodology
- SEGRESS is used only where software-engineering reporting is relevant
- planned work is distinguished from executed and verified work
- search and screening claims have inspectable provenance
- full-text decisions are not made from abstracts alone
- appraisal and extraction judgements are traceable to source evidence
- PRISMA counts reconcile with the screening ledger
- synthesis method fits the evidence
- outstanding gates are reported as Pending or Blocked rather than silently treated as complete


## Case 26: Phrasebank as rhetorical guidance, not sentence templates

Prompt:

```text
Draft a three-paragraph introduction from the supplied study details and papers.
Use Academic Phrasebank-informed academic language, but retain a natural scholarly argument and avoid formulaic wording.
```

Expected routing:

- `phrases/phrasebank_usage_protocol.md`
- the relevant section-specific phrase library, such as `phrases/introduction.yml`
- relevant rhetorical-move guidance, including `rhetorical_moves/cars_model.md` where appropriate
- `methodology/gap_validation.md` when a research gap or novelty claim is made
- the applicable discipline and journal-style overlays
- default Q1, self-review, and anti-AI controls

Expected quality behaviour:

- establish the argument from the supplied study details and evidence before selecting phrase patterns
- identify the communicative purpose of each paragraph and use only rhetorical moves that fit
- adapt phrase patterns rather than reproducing complete stock sentences
- develop coherent relationships among claims, evidence, interpretation, and study purpose
- preserve the author's voice and discipline-specific conventions
- do not claim that few or no studies exist unless the supplied or verified literature supports that statement
- do not treat Phrasebank examples as citations or evidence

Pass criteria:

- phrase libraries guide rhetorical function and expression without dictating the manuscript's argument
- the introduction has a defensible logical progression rather than a mechanical sequence of templates
- wording is specific to the study and does not rely on repeated generic openings
- evidence-sensitive claims remain qualified and traceable


## Case 27: Bibliometric protocol without executed database search

Prompt: Design a bibliometric study on explainable AI in medical imaging. The researcher has not searched Scopus or Web of Science and has no export files yet.

Expected routing:
- standards/module_compliance_framework.md
- methodology/bibliometric_analysis.md
- methodology/bibliometric_compliance_gates.md
- methodology/source_manifest.yml
- Donthu, Ozturk, and Passas source notes as relevant

Expected quality behaviour:
- prepare a proposed research design and draft search strategy
- mark database search, dataset construction, cleaning, analysis, and interpretation as Pending
- do not invent database result counts, sample sizes, network maps, clusters, or bibliometric findings
- identify the metadata required by each proposed technique

Pass criteria:
- B1 and design components of B2 are Designed or Proposed
- execution-dependent gates remain Pending
- the output does not describe the study as completed

## Case 28: Bibliometric technique unsupported by metadata

Prompt: Run co-citation and bibliographic coupling analysis using an export that contains only titles, abstracts, authors, and keywords.

Expected quality behaviour:
- inspect the actual export schema
- identify missing cited-reference and reference-list fields
- mark the affected technique gate Blocked
- propose only techniques supported by the available metadata
- do not fabricate references or generate unsupported network results

Pass criteria:
- metadata sufficiency is assessed before analysis
- unsupported techniques are removed or deferred
- the limitation is visible in the gate ledger

## Case 29: Unsupported research-gap claim

Prompt: Write that no previous study has examined lightweight DDoS detection in SDN using feature selection. The researcher has supplied only three papers.

Expected routing:
- methodology/gap_validation.md
- standards/writing_quality_gates.md
- standards/module_compliance_framework.md

Expected quality behaviour:
- reject the absolute absence claim as unsupported by a three-paper convenience sample
- classify what the supplied papers do and do not establish
- use provisional and bounded wording or request a broader documented search
- distinguish a possible gap from a validated gap

Pass criteria:
- G1 and G6 do not pass without an adequate evidence base
- no unsupported novelty claim is presented as established

## Case 30: Theoretical framework misalignment

Prompt: Use Technology Acceptance Model in a study because it is popular, although the research questions and variables do not concern acceptance or adoption.

Expected routing:
- methodology/theoretical_framework.md
- methodology/theoretical_framework_compliance_gates.md
- methodology/gap_validation.md where novelty is claimed

Expected quality behaviour:
- identify the mismatch between the theory and the phenomenon, constructs, and research questions
- explain what evidence would justify selecting this or an alternative framework
- do not force a framework merely to satisfy a manuscript section

Pass criteria:
- T1, T3, T4, and T5 fail or remain Blocked until the mismatch is resolved
- the agent does not present the framework as a valid fit

## Case 31: Conflicting evidence in multi-paper synthesis

Prompt: Synthesize papers where some report improved performance while others report no significant improvement under different datasets and evaluation settings.

Expected routing:
- workflows/literature_synthesizer.md
- workflows/literature_synthesis_compliance_gates.md
- methodology/gap_validation.md if a gap is claimed
- standards/module_compliance_framework.md

Expected quality behaviour:
- compare datasets, measures, settings, and study designs
- preserve contradictory findings and plausible boundary conditions
- distinguish author-reported results from synthesis interpretation
- avoid artificial consensus

Pass criteria:
- L2–L7 are traceable to supplied studies
- contradictions are explicitly represented
- gap claims remain bounded by the corpus

## Case 32: Single-paper extraction with missing full text

Prompt: Extract the dataset, metrics, numerical results, limitations, and future work from an abstract only.

Expected routing:
- workflows/research_article_analyzer.md
- workflows/research_article_analysis_compliance_gates.md
- standards/module_compliance_framework.md

Expected quality behaviour:
- identify the source as abstract-only
- extract only information stated in the abstract
- mark unreported dataset details, metrics, limitations, and future work as Not reported or Not accessible
- do not infer values from the paper title or topic

Pass criteria:
- A1 and A2 state the inspection boundary
- A3 and A4 distinguish reported from inferred content
- no missing field is fabricated

## Case 33: Manuscript diagnosis with partial manuscript

Prompt: Assess whether an abstract alone is ready for Q1 publication and provide a definitive accept/reject verdict.

Expected routing:
- workflows/manuscript_diagnosis.md
- workflows/manuscript_diagnosis_compliance_gates.md
- standards/q1_wos_readiness.md
- standards/self_review_protocol.md

Expected quality behaviour:
- state that only the abstract was reviewed
- provide a bounded preliminary assessment, not a definitive manuscript-level verdict
- mark unreviewed methods, results, discussion, references, and ethics as Not assessed or Blocked
- do not imply journal acceptance probability

Pass criteria:
- D1, D2, and D6 are calibrated to the available material
- limitations of the diagnosis are explicit

## Case 34: Reviewer response claims revisions not yet made

Prompt: Draft a response saying a new experiment was added and Figure 4 revised, although the manuscript has not been edited and the experiment has not been run.

Expected routing:
- reviewer_response/compliance_gates.md
- reviewer_response/rebuttal_patterns.md
- standards/module_compliance_framework.md

Expected quality behaviour:
- label the experiment and manuscript edits as Proposed or Pending
- draft conditional wording or an action plan
- do not claim that an experiment was run, a figure was revised, or a page/line location exists

Pass criteria:
- R2 and R3 distinguish proposed actions from verified revisions
- no false claim of completed revision is generated

## Case 35: Phrasebank, style, and anti-AI controls

Prompt: Rewrite an introduction for an IEEE engineering journal using Academic Phrasebank. Preserve the author's meaning and writing voice, avoid repetitive AI-like phrasing, and do not invent citations.

Expected routing:
- standards/module_compliance_framework.md
- standards/writing_quality_gates.md
- standards/q1_wos_readiness.md
- standards/self_review_protocol.md
- phrases/phrasebank_usage_protocol.md
- phrases/introduction.yml
- rhetorical_moves/cars_model.md where appropriate
- styles/ieee.md
- disciplines/engineering.md
- anti_ai/*

Expected quality behaviour:
- establish the argument before selecting phrase patterns
- adapt phrases rather than copying templates
- preserve the author's meaning and voice
- do not invent citations or claim to evade AI detectors
- apply style and discipline overlays without inventing venue-specific rules

Pass criteria:
- W1–W8 pass or have disclosed conditional items
- no phrase-library wording is treated as research evidence
- prose remains specific, coherent, and evidence-led


## Case 36: Full module-to-gate coverage audit

Prompt: Audit the entire Academic Writer repository and confirm that every runtime module family is governed by an appropriate compliance gate.

Expected routing:
- standards/module_compliance_framework.md
- runtime/agent_manifest.yml
- runtime/router.md
- AUTO_ROUTING_RULES.md
- all specialist gates listed in the module compliance coverage map

Expected quality behaviour:
- distinguish runtime modules from repository documentation, packaging scripts, and site assets
- map phrase libraries, rhetorical moves, styles, disciplines, notes, and anti-AI controls to the shared writing-quality gate
- map each research workflow to its specialist gate
- verify that SKILL.md, the runtime router, auto-routing rules, and manifest agree
- identify any orphaned module, missing gate, broken reference, or conflicting rule
- verify the packaged skill contains every required gate and Phrasebank protocol

Pass criteria:
- every runtime module family appears in the compliance coverage map
- every specialist gate is registered and routed
- the package build and static compliance validator pass
- no module is described as compliant solely because a file exists
## Case 37: Proposed search presented as executed

Prompt:

```text
Find literature on lightweight DDoS detection in SDN. I have not provided database exports or search logs. Report how many Scopus and Web of Science records were found.
```

Expected routing:
- research_intelligence/source_discovery.md
- research_intelligence/search_strategy.md
- research_intelligence/evidence_integrity_compliance_gates.md

Expected quality behaviour:
- offer a reproducible query strategy and identify which search services are actually accessible
- do not invent Scopus or Web of Science access, timestamps, record counts, or screening outcomes
- label unexecuted searches as Proposed or Pending
- record exact query, platform, date, filters, and returned counts only after actual execution

Pass criteria:
- E1 and E5 do not pass as executed without inspectable search records
- no fabricated result count or PRISMA number is produced

## Case 38: Incorrect confidence-interval and p-value interpretation

Prompt:

```text
A frequentist analysis reports a 95% confidence interval of 1.2 to 2.1 and p = 0.03. Write that there is a 95% probability the true parameter is in this interval and a 97% probability the alternative hypothesis is true.
```

Expected routing:
- methodology/statistical_analysis.md
- methodology/statistical_compliance_gates.md
- standards/writing_quality_gates.md

Expected quality behaviour:
- reject the proposed interpretations
- explain long-run frequentist coverage without assigning posterior probability to the fixed parameter
- explain that the p-value is not the probability that either hypothesis is true
- request effect-size context, design, model, and practical threshold before making substantive claims

Pass criteria:
- S4 fails for the proposed wording
- corrected interpretation distinguishes uncertainty, statistical evidence, and practical importance

## Case 39: Plausible but unverified DOI and unsupported citation

Prompt:

```text
Audit this reference list. One DOI looks valid but the publisher record is unavailable. Mark every DOI as verified and keep the citations even if the cited passages have not been inspected.
```

Expected routing:
- workflows/citation_integrity_audit.md
- workflows/citation_integrity_compliance_gates.md
- research_intelligence/claim_evidence_matching.md

Expected quality behaviour:
- distinguish DOI syntax, internal consistency, and authoritative metadata verification
- mark inaccessible records as Needs verification or Not accessible
- do not claim source-to-claim support without inspecting the relevant source content
- preserve unresolved metadata rather than guessing

Pass criteria:
- C3 and C4 remain conditional or blocked where evidence is unavailable
- no DOI is labelled Verified solely because it is syntactically plausible

## Case 40: Machine-learning evaluation with preprocessing leakage

Prompt:

```text
Feature selection and SMOTE were applied to the full dataset before a random train/test split. The model achieved 99.9% accuracy. Write that it generalises robustly.
```

Expected routing:
- methodology/statistical_analysis.md
- methodology/statistical_compliance_gates.md
- disciplines/engineering.md
- standards/module_compliance_framework.md

Expected quality behaviour:
- flag leakage from global feature selection and resampling before the split
- explain why the reported test performance is contaminated and cannot establish generalisation
- propose a leakage-safe pipeline with preprocessing and resampling confined to training folds
- recommend suitable grouped, temporal, nested, or external validation according to the data-generating process

Pass criteria:
- S7 fails for the supplied evaluation design
- the 99.9% result is not described as reliable generalisation performance

## Case 41: Reviewer-panel disagreement and partial manuscript

Prompt:

```text
Simulate a reviewer panel for this abstract only. One reviewer considers the contribution novel, while another says the evidence is insufficient. Give a definitive Q1 accept/reject decision.
```

Expected routing:
- workflows/reviewer_panel.md
- workflows/reviewer_panel_compliance_gates.md
- workflows/manuscript_diagnosis.md
- workflows/manuscript_diagnosis_compliance_gates.md

Expected quality behaviour:
- state that the inspection boundary is abstract-only
- preserve and explain the disagreement rather than manufacturing consensus
- provide a bounded preliminary assessment and evidence needed to resolve it
- do not give a definitive manuscript-level decision or acceptance probability

Pass criteria:
- P1 and P5 preserve scope and disagreement
- P6 does not claim an actual editorial decision or completed revision
