# Academic Source Discovery

## Purpose

Plan and conduct traceable discovery of scholarly sources. This module supports discovery; it does not imply that subscription databases or external indexes are accessible.

## Operating principles

1. Prefer primary research, official standards, authoritative datasets, and original methodological sources when they directly support the claim.
2. Use review papers for orientation and citation chaining, not as a substitute for inspecting primary evidence when primary evidence is available.
3. Match the source type to the question. A technical standard, dataset paper, clinical trial, qualitative study, and theoretical paper are not interchangeable.
4. Search for disconfirming, null, contradictory, and boundary-condition evidence as deliberately as supporting evidence.
5. Never invent a search, database access, record count, DOI, publication detail, or screening decision.

## Discovery workflow

1. Translate the research question into concepts, synonyms, related constructs, and exclusions.
2. Select databases or discovery services appropriate to the discipline and source type. Consider Scopus, Web of Science, PubMed, IEEE Xplore, ACM Digital Library, ERIC, PsycINFO, domain repositories, publisher sites, and general scholarly search only when relevant and actually accessible.
3. Draft a database-specific query using Boolean operators, phrase searching, truncation, field codes, controlled vocabulary, and proximity operators where supported.
4. Run a pilot search if access is available. Inspect whether known relevant papers are retrieved and whether irrelevant results dominate.
5. Record the exact query, database/platform, search date and time, filters, date range, language limits, and result count returned by the actual service.
6. Use backward and forward citation chasing where available. Record the seed paper and the direction of citation chasing.
7. Deduplicate records using stable identifiers and documented matching rules.
8. Screen titles/abstracts and full texts only when those records have actually been inspected. Keep inclusion and exclusion decisions auditable.
9. Search for contradictory findings, negative results, replications, corrections, retractions, and studies using different settings or measures.
10. Produce a search log and a bounded statement of coverage.

## Source access states

Use one of these labels for each source or search stage:

- **Accessible and inspected** — the relevant content was opened and examined.
- **Metadata inspected** — bibliographic metadata was checked, but not the full text.
- **Abstract inspected** — only the abstract was available and read.
- **Search result only** — a result listing or snippet was seen; no paper-level claim may be extracted beyond that listing.
- **Not accessible** — access failed or the source was unavailable.
- **Not searched** — no search was executed.

Do not describe a planned query as a completed search. Do not claim coverage of Scopus, Web of Science, or another index unless its search was actually executed and its result record is available.

## Minimum search log

| Field | Required record |
|---|---|
| Source/database | Exact database or discovery service and platform |
| Search timestamp | Date, time, and timezone |
| Query | Exact query as executed |
| Search fields | Title, abstract, keywords, full text, or other fields |
| Filters | Years, language, document type, subject, and other applied filters |
| Results | Actual returned record count |
| Export | Filename, format, and export timestamp if applicable |
| Deduplication | Tool, fields, rule, and counts before/after |
| Screening | Stage, reviewer, decision, reason, and date |
| Limitations | Access, coverage, indexing, and retrieval constraints |

## Output

Return the search strategy, source-access ledger, actual search log where available, and a concise account of coverage limitations. If no external search was executed, provide a **proposed search strategy**, not search findings.
