# GitHub Actions artifact retention

## Policy

- Retain temporary CI build and package artifacts for one day.
- Use repository releases or the documented installation channel for long-term distribution.
- Do not use Actions artifacts as the only permanent copy of a package, dataset or research result.
- Cleanup may delete artifacts only when the parent workflow run is completed. Active, queued, in-progress and unverified runs must be skipped.

## 2026-12-17 cleanup

The approved one-time cleanup removed 11 artifacts from completed workflow runs (1,936,960 bytes; 1.85 MiB). No active or unknown workflow-run artifacts were deleted. The post-cleanup artifact inventory returned zero.

The cleanup workflow was temporary and has been removed from the final branch tree. The package build workflow now explicitly sets `retention-days: 1` for its skill and plugin archives.
