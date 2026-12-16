# Bibliometric Analysis Compliance Gates

## Purpose

This module is mandatory for bibliometric analysis, science mapping, citation analysis, co-citation, bibliographic coupling, co-word analysis, keyword co-occurrence, co-authorship analysis, and bibliometric work using Web of Science, Scopus, or other bibliographic exports.

Use it alongside methodology/bibliometric_analysis.md, methodology/source_manifest.yml, the relevant Donthu, Ozturk, and Passas source notes, and the Module Compliance Framework.

The gates distinguish a proposed bibliometric design from an analysis actually executed and verified on a defined dataset.

## Work-state and gate-outcome vocabulary

Use the common work-state and gate-outcome vocabulary in standards/module_compliance_framework.md. Never mark a search, cleaning operation, analysis, map, or interpretation as Executed or Verified unless its inputs and outputs are available for inspection.

## Gate B1 — Methodological suitability and study scope

Record the research aim, scope boundaries, unit of analysis, field definition, and research questions. Explain why bibliometric analysis is suitable for the intended purpose and corpus.

Acceptance:
- the questions are answerable through bibliometric evidence
- the expected corpus and metadata are plausibly sufficient for the planned techniques
- bibliometric analysis is not being used as a substitute for close qualitative synthesis or meta-analysis
- corpus size is considered alongside network density, field maturity, coverage, and research purpose; no universal minimum-paper threshold is invented

## Gate B2 — Database and search provenance

For every database and platform actually searched, preserve:
- database and platform name
- exact query, fields, Boolean operators, truncation, and phrase logic
- search date
- date range and all filters
- document types, languages, and subject categories selected
- result count returned by the database
- export format, export date, and export filename

Acceptance:
- every claimed search is supported by an inspectable search record or export
- a planned query is labelled Designed or Proposed, not Executed
- web search results are not represented as Scopus or Web of Science database results
- if multiple databases are combined, the rationale and harmonisation plan are stated

## Gate B3 — Dataset provenance and sample construction

Record the original exports, source database, export batches, record counts, identifiers, and any transformations. Preserve the original files unchanged.

Acceptance:
- the analysed corpus can be traced to named source exports
- initial, filtered, deduplicated, and final counts are calculated from the records
- record identifiers remain stable or a documented crosswalk is retained
- the final sample definition and exclusion rules are explicit
- file hashes or equivalent integrity records are retained when reproducibility or auditability requires them

## Gate B4 — Eligibility and filtering

Define inclusion and exclusion criteria before final sample claims. Record each filter, its rationale, and its effect on the corpus. Use title/abstract screening where required to remove out-of-scope records.

Acceptance:
- every filter is reproducible and justified
- screening decisions are traceable to record identifiers and available metadata or full text
- exclusions are not invented retrospectively to fit a desired sample
- records with insufficient information are marked unresolved or retained for human adjudication rather than silently classified

## Gate B5 — Deduplication and data cleaning

Document duplicate-detection keys, matching rules, manual resolution, canonical-record selection, and all normalization procedures. Address author names, affiliations, sources, countries, and keywords only where relevant.

Acceptance:
- the original dataset is preserved
- each cleaning transformation is documented and reproducible
- ambiguous author or institution identities are not merged without evidence
- keyword thesauri preserve meaningful distinctions and are versioned
- removed records and changed metadata can be audited

## Gate B6 — Metadata sufficiency and technique fit

Before running each technique, verify that the required fields exist and are sufficiently complete.

Examples:
- co-citation analysis requires cited-reference data of usable quality
- bibliographic coupling requires reference-list data
- co-word analysis requires usable author keywords, index keywords, or explicitly documented text-derived terms
- co-authorship analysis requires usable author and affiliation metadata
- citation analysis requires citation counts and a clear database/time context
- performance analysis requires reliable author, source, institution, country, and publication metadata for the indicators claimed

Acceptance:
- each technique is supported by the actual fields in the export
- missing or incomplete metadata are disclosed
- a technique is removed or redesigned when its required data are unavailable
- metadata coverage is reported where it affects interpretation

## Gate B7 — Analysis parameters and sensitivity

For every analysis, record the unit of analysis, counting method, normalization method, thresholds, minimum occurrence or citation values, clustering settings, time slicing, and other material parameters. Distinguish software defaults from researcher-selected values.

Acceptance:
- parameter choices are justified in relation to the research question and corpus
- no universal threshold is presented as mandatory without methodological support
- relevant alternatives or sensitivity checks are considered where parameter choices could change the map
- counting and normalization choices are reported accurately

## Gate B8 — Execution and reproducibility

Record the software and version, package versions, scripts, settings, random seeds where applicable, processing logs, and output files.

Acceptance:
- the stated analysis was actually run on the identified dataset
- key outputs can be regenerated from preserved inputs and settings to the extent claimed
- screenshots or exported maps alone are not treated as a complete reproducibility record
- failed or partial runs are disclosed

## Gate B9 — Interpretation and inference limits

Interpret networks and clusters using the underlying items, links, labels, and supporting literature. Explain the basis for cluster names and thematic claims.

Acceptance:
- cluster labels are not accepted uncritically from software or AI
- citation frequency is not equated automatically with quality, truth, or current importance
- temporal, database-coverage, language, self-citation, field-size, and metadata biases are considered where relevant
- co-occurrence or citation association is not presented as causation
- future directions are framed as informed opportunities, not deterministic forecasts

## Gate B10 — Reporting and consistency audit

Reconcile the research questions, database methods, sample counts, cleaning, techniques, parameters, tables, figures, and conclusions.

Acceptance:
- all reported numbers match the analysed dataset and outputs
- every map and table has a substantive interpretation
- performance analysis and science mapping are distinguished
- limitations reflect actual database and metadata constraints
- no result or cluster interpretation is reported without supporting output

## Gate B11 — Human validation and AI boundaries

AI may assist with search-term drafting, code scaffolding, data-cleaning suggestions, cluster-label proposals, and first-pass interpretation. Human researchers remain responsible for approving scope, eligibility, cleaning rules, parameter decisions, cluster interpretation, and final scholarly claims.

Acceptance:
- AI suggestions are not represented as independent expert validation
- material cleaning and interpretation decisions are reviewed by the researcher
- uncertainty and unresolved decisions remain visible

## Required bibliometric compliance ledger

For substantial design or execution work, provide this ledger:

| Gate | Status | Evidence or decision | Outstanding action |
|---|---|---|---|
| B1 Method suitability and scope | | | |
| B2 Database and search provenance | | | |
| B3 Dataset provenance and sample | | | |
| B4 Eligibility and filtering | | | |
| B5 Deduplication and cleaning | | | |
| B6 Metadata sufficiency and technique fit | | | |
| B7 Parameters and sensitivity | | | |
| B8 Execution and reproducibility | | | |
| B9 Interpretation | | | |
| B10 Reporting consistency | | | |
| B11 Human validation | | | |

A protocol-design task may pass B1–B2 as Designed while execution-dependent gates remain Pending. If a selected technique cannot be supported by the available metadata, mark the gate Blocked and revise the analysis plan rather than fabricate or infer missing fields.

## Router rule

Load this module whenever the task is bibliometric, science-mapping, citation-network, or export-driven bibliographic analysis. It is mandatory alongside methodology/bibliometric_analysis.md.
