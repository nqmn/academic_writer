# Statistical Analysis Compliance Gates

Use with methodology/statistical_analysis.md for inferential statistics, regression, model evaluation, experimental results, and quantitative manuscript reporting.

## S1 — Question, estimand, and design

Identify the research question, target estimand, unit of analysis, design, sampling/assignment process, and intended population.

Acceptance:
- the analysis addresses the stated question
- the design supports the level of inference claimed
- dependent observations and clustering are handled

## S2 — Data provenance and integrity

Record dataset/source, version, collection period, inclusion/exclusion rules, variable definitions, missingness, and transformations.

Acceptance:
- analysis denominator is traceable
- cleaning and exclusions are documented
- no result is inferred from unavailable raw data

## S3 — Method and assumption fit

Justify the statistical test/model and assess relevant assumptions and diagnostics.

Acceptance:
- method matches outcome type, design, and data structure
- assumptions are checked using appropriate evidence
- violations and remedial methods are disclosed

## S4 — Estimation and uncertainty

Report estimates, units, effect sizes, and suitable uncertainty intervals.

Acceptance:
- frequentist confidence intervals and Bayesian credible intervals are interpreted correctly
- p-values are not treated as effect sizes or probabilities that hypotheses are true
- statistical and practical importance are distinguished

## S5 — Multiplicity and analytic flexibility

Identify primary, secondary, subgroup, and exploratory analyses; disclose model selection and multiple-testing handling.

Acceptance:
- multiplicity strategy is stated where relevant
- post hoc analyses are not presented as prespecified confirmation
- researcher degrees of freedom are visible

## S6 — Robustness and sensitivity

Check whether conclusions depend on plausible alternative specifications, exclusions, assumptions, or data partitions.

Acceptance:
- material sensitivity checks are reported or explicitly unavailable
- contradictory or unstable findings are not hidden

## S7 — Machine-learning leakage and evaluation

For predictive or ML studies, inspect split integrity, preprocessing, feature selection, resampling, tuning, threshold selection, grouping, temporal structure, and external validation.

Acceptance:
- no test information enters training or model selection
- validation design reflects deployment or generalisation claims
- metrics are appropriate to prevalence and error costs
- uncertainty and computational constraints are reported where material

## S8 — Reproducibility and reporting

Record software, versions, seeds, code/data availability, analysis denominator, metric definitions, and enough model/test detail to reproduce the result.

Acceptance:
- reported numbers trace to supplied data or execution output
- no missing result is fabricated
- manuscript wording matches the actual analysis

## S9 — Claim and conclusion calibration

Check that discussion and conclusion statements remain within the design, uncertainty, and validation scope.

Acceptance:
- causal claims have a defensible identification basis
- external validity is bounded
- limitations and uncertainty are not omitted

Report outcomes as PASS, CONDITIONAL, FAIL, BLOCKED, or N/A and work states as Designed, Proposed, Executed, Verified, Pending, or Blocked.
