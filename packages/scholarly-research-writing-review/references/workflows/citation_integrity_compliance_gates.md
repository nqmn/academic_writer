# Citation Integrity Compliance Gates

Use with workflows/citation_integrity_audit.md and the Module Compliance Framework.

## C1 — Manuscript and reference scope

Identify manuscript version, citation style, bibliography scope, and excluded reference types.

Acceptance:
- the audited version and scope are explicit
- parsing limitations are disclosed

## C2 — In-text and bibliography reconciliation

Match in-text citations to bibliography entries and identify uncited references or unmatched citations.

Acceptance:
- unmatched items are listed rather than silently removed
- author/year ambiguities remain visible

## C3 — Metadata verification

Verify bibliographic metadata against authoritative inspected records where access exists.

Acceptance:
- DOI syntax is not treated as DOI resolution
- unverified user-supplied metadata is labelled
- conflicting records are not silently merged

## C4 — Claim relevance and source support

Inspect the cited passage or relevant source content when assessing whether a citation supports a claim.

Acceptance:
- topical similarity is not treated as direct support
- source access depth is disclosed
- claim-to-source mismatch is flagged

## C5 — Publication-status integrity

Check corrections, retractions, expressions of concern, preprint versions, and superseded standards when relevant and verifiable.

Acceptance:
- status concerns are evidence-backed
- absence of a detected notice is not described as proof of no concern

## C6 — Formatting and final consistency

Apply the requested reference style only after source identity is established.

Acceptance:
- formatting does not alter source identity
- duplicate and incomplete entries are reported
- no missing metadata is invented

Report gate outcomes and the verification boundary.
