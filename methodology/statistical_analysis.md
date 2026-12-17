# Statistical Analysis and Interpretation

## Purpose

Provide a discipline-aware framework for selecting, checking, interpreting, and reporting statistical analyses. This module guides reasoning; it does not replace a statistician, domain-specific reporting standard, or executable analysis on the actual data.

## 1. Start with the estimand and design

Before choosing a test or model, identify:
- research question and target estimand
- unit of analysis and sampling or assignment mechanism
- study design, time structure, repeated measures, clustering, and dependence
- outcome type, predictors, covariates, and plausible confounders
- target population and intended generalisation
- missing-data mechanism assumptions and measurement quality

Do not choose a test solely because it is common in the discipline. Match the analysis to the design, estimand, data structure, and assumptions.

## 2. Data and assumption checks

Inspect variable definitions, coding, ranges, duplicates, impossible values, missingness, outliers, distributional shape, dependence, and data provenance. Distinguish data cleaning decisions made before analysis from post hoc exclusions.

Check assumptions relevant to the selected method, such as:
- independence or the specified dependence structure
- linearity and functional form
- residual distribution and variance structure where required
- homoscedasticity or appropriate robust alternatives
- multicollinearity and influential observations
- proportional hazards, overdispersion, or other model-specific assumptions
- sampling, censoring, and missing-data assumptions

Do not treat a non-significant assumption test as proof that an assumption holds. Combine diagnostics, design knowledge, and sensitivity analysis.

## 3. Estimation and uncertainty

Report estimates with units and uncertainty intervals. Explain the estimand and interval method.

For a frequentist 95% confidence interval, the correct long-run interpretation is that, under the model and sampling assumptions, 95% of intervals produced by repeated application of the procedure would cover the fixed parameter. Do not say that there is a 95% probability that the fixed parameter lies inside the already-observed interval.

A Bayesian credible interval has a different interpretation conditional on the model and prior: it can express posterior probability mass for the parameter interval.

Report effect sizes and practical meaning, not p-values alone. Distinguish:
- statistical significance
- magnitude of effect
- precision / uncertainty
- practical, clinical, engineering, or policy importance

A p-value is not the probability that the null hypothesis is true, nor a measure of effect size or replication probability. Interpret it in context and avoid binary conclusions based only on a threshold.

## 4. Multiple testing, model selection, and robustness

Identify primary versus exploratory analyses. Account for multiplicity when many hypotheses, outcomes, subgroups, or model variants are tested. State the correction or control strategy and its rationale.

Document model-selection choices, transformations, exclusions, subgroup analyses, and stopping decisions. Use sensitivity analyses to examine plausible alternatives. Do not present post hoc exploratory findings as confirmatory.

Where appropriate, discuss power, precision, sample-size justification, minimum detectable effect, and the consequences of small samples. A post hoc observed-power calculation should not substitute for reporting estimates and uncertainty.

## 5. Regression and causal interpretation

For regression models, report outcome coding, predictors, reference categories, covariate rationale, functional form, model diagnostics, uncertainty, and relevant fit or predictive measures.

Association does not establish causation. Causal language requires a defensible identification strategy and explicit assumptions, such as randomisation, a credible natural experiment, instrumental-variable assumptions, difference-in-differences assumptions, or an appropriate causal model. State residual confounding and threats to identification.

## 6. Machine-learning and computational experiments

Treat predictive performance as an empirical estimate tied to a specific dataset, split strategy, preprocessing pipeline, threshold, and target population.

Mandatory checks:
- split data before fitting any data-dependent preprocessing, feature selection, resampling, or tuning
- keep all learned transformations inside training folds or pipelines
- use group-aware or time-aware splits when observations are clustered or temporally dependent
- use nested cross-validation when tuning and performance estimation would otherwise share information
- select thresholds using training/validation data, not the final test set
- prevent subject, session, device, flow, window, or near-duplicate leakage across splits
- report class prevalence and confusion-matrix-derived metrics
- include precision, recall/sensitivity, specificity, F1, false-positive rate, ROC-AUC and PR-AUC as appropriate to the problem
- assess calibration when predicted probabilities inform decisions
- compare against relevant baselines and ablations
- report computational cost, latency, memory, and deployment constraints when operational efficiency is claimed
- use external or temporal validation where feasible and state dataset-shift limitations

Accuracy alone is inadequate under material class imbalance. PR-AUC is often informative for rare positive classes; ROC-AUC and PR-AUC answer different questions and should not be treated as interchangeable. State the positive class and exact metric definitions.

For cross-validation, report fold design, stratification or grouping, repetitions, random seeds where relevant, and whether reported uncertainty reflects fold variability, bootstrap sampling, or another method. Do not treat fold standard deviation as a confidence interval for generalisation without justification.

## 7. Reporting and reproducibility

Report enough information for a reader to understand and reproduce the analysis:
- sample size and analysis denominator for each result
- exclusions and missing-data handling
- model or test specification
- assumptions and diagnostics
- estimates, units, effect sizes, intervals, and exact p-values where appropriate
- multiplicity and sensitivity analyses
- software, package versions, random seeds, and code/data availability where relevant

Do not invent calculations, p-values, confidence intervals, test statistics, software versions, or results. If data or executable outputs are unavailable, provide a proposed analysis plan or interpret only the supplied outputs.

## 8. Output structure

For a statistical interpretation, prefer:
1. Research question and estimand
2. Data and design
3. Analysis method and assumptions
4. Main estimate and uncertainty
5. Practical interpretation
6. Robustness and limitations
7. Reporting-ready text
8. Reproducibility notes

Use the statistical compliance gates and the universal Module Compliance Framework for substantial analysis tasks.
