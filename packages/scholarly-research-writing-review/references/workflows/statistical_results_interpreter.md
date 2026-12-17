# Statistical Results Interpreter

## Purpose

Interpret statistical and computational results and produce accurate manuscript-ready reporting without inventing analyses.

## Inputs

Prefer the analysis output, dataset dictionary, study design, protocol or hypotheses, sample-flow information, model specification, and relevant code. If only a table or abstract is supplied, state that inspection boundary.

## Workflow

1. Identify the design, research question, estimand, outcome, predictors, sample, and analysis denominator.
2. Inspect variable coding, units, comparison groups, and reference categories.
3. Identify the actual test/model and whether its assumptions and diagnostics are available.
4. Extract reported estimates, effect sizes, uncertainty intervals, p-values, and model metrics exactly.
5. Verify arithmetic and internal consistency when source values permit recalculation; label recalculated values.
6. Interpret uncertainty and practical meaning. Do not equate statistical significance with importance.
7. For ML, inspect class prevalence, split design, leakage risks, threshold selection, metric definitions, calibration, and external validation.
8. Compare results with hypotheses and prior evidence without changing the reported result.
9. Identify unsupported causal, generalisability, or superiority claims.
10. Draft Results text separately from Discussion interpretation.
11. Apply statistical compliance gates and the writing-quality gates.

## Output

Provide:
- concise result summary
- table of reported estimates and metrics
- interpretation and uncertainty
- assumptions/diagnostics status
- limitations and robustness concerns
- reporting-ready Results prose
- separate Discussion implications where requested
- statistical gate ledger for substantial analysis

Never generate a p-value, confidence interval, effect size, metric, sample size, or test result unless it is supplied or computed from accessible data with the calculation method disclosed.
