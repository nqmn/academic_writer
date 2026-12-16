# SLR Methodological Compliance Gates

## Purpose

This module is an execution-integrity and reporting-control layer for systematic literature reviews (SLRs), systematic mapping studies (SMSs), and tertiary studies. Use it with `slr_kitchenham.md` and the applicable source notes. It does not replace the review methodology or the relevant reporting guideline.

The objective is to prevent a plan, a partial analysis, or AI-generated assumptions from being represented as a completed systematic review.

## 1. Review-type and methodology selection

Before designing the workflow, identify the intended review type:

- **SLR:** focused questions and critical synthesis of evidence are central.
- **SMS:** the purpose is to classify and map a broad or emerging field, its topics, methods, venues, or trends.
- **Tertiary study:** the units of analysis are existing secondary studies.
- **Scoping review or another evidence synthesis:** do not automatically force it into the SLR/SMS route. Select a domain-appropriate method and reporting guidance, using a supplied or verified authoritative source.

Select methods by research domain and review purpose. Kitchenham is the review-process foundation in this repository for software-engineering secondary studies; do not apply it as a universal protocol to every discipline.

Keep methodology and reporting distinct:

- **Kitchenham:** review-process planning and conduct where applicable, especially software engineering.
- **PRISMA 2020:** systematic-review reporting completeness; it is not, by itself, a complete review-conduct methodology.
- **SEGRESS:** reporting guidance for software-engineering secondary studies; apply it when the domain or user request warrants it.
- Other domain-specific methods and reporting extensions must be selected only when relevant and supported by appropriate sources.

If the review type or domain changes the method materially, clarify it before proceeding.

## 2. Evidence-state vocabulary

Every review task must distinguish these states:

- **Designed:** a protocol, search strategy, form, or plan has been prepared.
- **Proposed:** a method or decision is recommended but has not been executed.
- **Executed:** the stated operation was actually performed on identified records or data.
- **Verified:** the execution record and its consistency have been checked.
- **Pending:** required input or work is not yet available.
- **Blocked:** the task cannot proceed reliably with the available evidence.
- **Not applicable:** the item does not apply, with a brief reason.

Never describe a designed search as a conducted search. Never describe proposed screening criteria as completed screening. Never label a review complete while material stages remain pending or blocked.

## 3. Mandatory stage gates

### Gate 1 — Review question and design

Record:

- review purpose and rationale
- review type and domain
- primary and secondary research questions
- question framework, if appropriate to the discipline
- intended contribution and synthesis level

Acceptance: the review type, questions, and intended evidence are aligned. If not, revise the design before protocol finalisation.

### Gate 2 — Protocol

Specify before full execution:

- eligibility criteria, including population/context, concept/intervention, outcomes, study types, and date/language limits where relevant
- information sources and rationale for selecting them
- draft database-specific search strings
- search date or planned search window
- screening stages and decision rules
- reviewer roles and disagreement-resolution procedure
- quality appraisal or risk-of-bias approach appropriate to included study designs
- extraction fields and evidence-traceability requirements
- synthesis method and planned subgroup/comparison logic where relevant
- protocol registration or repository location, if applicable
- procedure for recording protocol amendments

Acceptance: criteria are operational enough that another reviewer could apply them. Do not silently change eligibility or methods after seeing results; document and justify amendments.

### Gate 3 — Search execution and provenance

For every source actually searched, preserve:

- database or source name and platform
- exact search string as executed
- date searched
- filters, limits, and fields searched
- result count returned by that source
- export filename or record identifier
- any search adaptation and its rationale

Search-string refinement may use a pilot or seed set where justified by the applicable method, but retain the protocol-first logic and document the refinement.

Acceptance: search claims are supported by search logs, exports, or other inspectable records.

If the agent cannot access a subscription database or the user has not supplied its export, it may design the search strategy but must state that execution remains pending. A web search is not equivalent to a Scopus, Web of Science, IEEE Xplore, or ACM Digital Library database search.

### Gate 4 — Deduplication and screening

Keep auditable counts and records for:

1. records identified from each source
2. records removed before screening, including duplicates and other documented reasons
3. records screened by title/abstract
4. records excluded at title/abstract stage
5. reports sought for retrieval
6. reports not retrieved
7. full-text reports assessed
8. full-text reports excluded, with explicit reasons
9. studies/reports included in the final review, distinguishing reports from studies when the reporting framework requires it

For each decision, preserve a stable record identifier and the applied reason or rule. Do not invent reviewer agreement, independent duplicate screening, or adjudication. AI-assisted screening is not automatically equivalent to two independent human reviewers.

Acceptance: decisions are traceable to the records actually supplied or accessed. If only titles or abstracts are available, do not claim full-text eligibility assessment.

### Gate 5 — Quality appraisal or risk of bias

Choose an appraisal instrument or criteria that fit the review question and included study designs. Do not apply a generic checklist indiscriminately across incompatible designs.

For each included study, retain:

- criterion-level judgement where the chosen instrument requires it
- supporting evidence and location in the paper
- rationale for each judgement
- handling of unclear or unreported information
- reviewer disagreement and resolution, if applicable

Do not conflate methodological quality, reporting completeness, and risk of bias. Do not fabricate numerical scores or imply that a score has a validated interpretation when it does not.

Acceptance: the appraisal is complete for the studies and criteria claimed, and every judgement has a defensible basis.

### Gate 6 — Data extraction and traceability

Use a consistent extraction form. Capture only fields relevant to the review questions and synthesis plan. Typical fields may include bibliographic details, context, design, sample, data source, intervention or technique, comparator, outcomes, measures, findings, limitations, and validity concerns.

For every substantive extracted finding, retain a trace to the source paper and, where available, its page, section, table, figure, or quotation span.

Distinguish:

- directly reported information
- values calculated by the review team
- reviewer interpretation
- information not reported or unclear

Do not infer missing numerical results as if they were reported. Double-check extracted values against the source before synthesis.

Acceptance: extracted records are complete enough for the planned synthesis and traceable to source evidence.

### Gate 7 — Evidence synthesis

Choose the synthesis method to fit the evidence and review questions:

- narrative synthesis for heterogeneous evidence
- thematic or qualitative synthesis for interpretive findings
- quantitative synthesis where measures and data permit meaningful comparison
- meta-analysis only where conceptual, clinical/methodological, and statistical comparability justify pooling

Do not force a meta-analysis because the review is systematic. Do not combine incompatible outcomes or designs without a defensible rationale.

Synthesis must move beyond paper-by-paper summaries. Examine convergence, divergence, patterns, context, methodological differences, uncertainty, and evidence gaps. Separate what the studies show from the review authors' interpretation.

Acceptance: each synthesis claim is supported by traceable extracted evidence, and limitations or uncertainty are visible.

### Gate 8 — Reporting and consistency audit

Select the reporting guideline appropriate to the review type and domain. For applicable systematic reviews, assess PRISMA 2020 reporting items; for software-engineering secondary studies, assess relevant SEGRESS items as well.

Before reporting completion, verify:

- review questions match the protocol and reported synthesis
- databases, search dates, exact strings, and limits are reported accurately
- screening counts reconcile arithmetically
- full-text exclusions have reasons and reconcile with the log
- included-study counts match the characteristics and extraction tables
- quality-appraisal totals match the underlying study-level records
- every table, figure, and synthesis statement matches the evidence
- protocol deviations are disclosed
- limitations and threats to validity reflect the actual process
- conclusions do not exceed the evidence

Acceptance: all material discrepancies are resolved or explicitly disclosed.

## 4. PRISMA count reconciliation

Do not generate a PRISMA flow diagram from guessed or approximate numbers. Build it from the screening ledger.

At minimum, check the arithmetic relationships represented by the applicable PRISMA flow diagram, including:

- records after deduplication = records identified minus records removed before screening, with all removal categories accounted for
- records screened = records after deduplication
- reports sought = records retained after title/abstract screening
- reports assessed = reports sought minus reports not retrieved
- reports included = reports assessed minus reports excluded at full text, subject to documented report/study distinctions and any additional PRISMA categories used

Use the correct flow-diagram variant for a new review, an updated review, or a review using other source types. If counts cannot be reconciled from the available records, mark the reporting gate **Blocked** and identify the missing ledger entries.

## 5. Required compliance ledger

For substantial SLR/SMS/tertiary-study work, provide a concise gate ledger in the working output or project record:

| Gate | Status | Evidence or outstanding requirement |
|---|---|---|
| Review design | | |
| Protocol | | |
| Search provenance | | |
| Deduplication and screening | | |
| Quality appraisal | | |
| Data extraction | | |
| Evidence synthesis | | |
| Reporting audit | | |

Use only the evidence-state vocabulary defined above. A protocol-design request can finish with Gates 1–2 marked Designed and later gates marked Pending; it must not be presented as a completed review.

## 6. Human oversight and AI boundaries

AI may assist with question refinement, search-term generation, screening support, metadata extraction, evidence organisation, synthesis drafting, and reporting checks.

Human researchers remain responsible for approving the protocol, eligibility decisions, quality/risk-of-bias judgements, interpretation, and final claims. Where a journal, institution, or review protocol requires independent reviewers, do not represent AI assistance as an independent human reviewer.

Record the role of AI assistance when required by the applicable journal, institution, or reporting policy.

## 7. Routing rule

Load this module whenever a request concerns an SLR, SMS, tertiary study, systematic review protocol, search strategy, screening, eligibility, quality appraisal, extraction, evidence synthesis, PRISMA flow, Kitchenham, or SEGRESS. Combine it with:

- `slr_kitchenham.md`
- `source_manifest.yml`
- the relevant local methodology source notes
- `workflows/literature_synthesizer.md`
- `standards/self_review_protocol.md`

Do not activate this full workflow for a routine single-paper summary or ordinary narrative literature review unless the user asks for systematic-review methods.
