# Citation and Bibliography Integrity Audit

## Purpose

Audit whether in-text citations and bibliography entries are internally consistent, bibliographically plausible, and appropriately connected to manuscript claims.

## Scope and limitations

This workflow is not a substitute for Crossref, publisher, library, Turnitin, or iThenticate services. External metadata is verified only when an authoritative source was actually queried and the returned record inspected. A DOI that looks syntactically valid is not thereby verified.

## Workflow

1. Identify the manuscript version and reference-list scope.
2. Parse in-text citations and bibliography entries without silently normalising ambiguous author names or years.
3. Match every in-text citation to a reference entry and every reference entry to at least one in-text citation, allowing for explicitly requested exceptions.
4. Detect likely duplicates, inconsistent author/year/title/venue fields, missing fields, malformed DOI/URL strings, and style inconsistencies.
5. Where an authoritative metadata service or publisher page is accessible, compare DOI, title, author list, year, venue, volume, issue, pages/article number, and publication status.
6. Check that the cited source actually supports the attached claim when the relevant source text is available. Use the claim-evidence matching workflow for substantive claim audits.
7. Flag possible retraction, correction, expression of concern, preprint/published-version mismatch, or superseded standard only when evidence is available.
8. Distinguish verified metadata from unresolved or user-supplied metadata.
9. Correct formatting only after source identity is sufficiently established.
10. Report unresolved items; never fill missing fields with plausible guesses.

## Audit statuses

- **Verified** — matched against an authoritative inspected record.
- **Internally consistent** — manuscript citation and bibliography agree, but external metadata was not checked.
- **Needs verification** — ambiguous, incomplete, or conflicting metadata.
- **Not found** — no matching record was found in the sources actually searched; this is not proof that the source does not exist.
- **Not accessible** — authoritative source could not be inspected.
- **Potential issue** — a possible duplicate, mismatch, status concern, or unsupported claim requires human review.

## Output

Provide a summary and an itemised audit table with manuscript citation, bibliography entry, issue, verification source/status, recommended action, and claim-support status where inspected. Do not claim a manuscript is plagiarism-free or citation-safe based only on formatting checks.
