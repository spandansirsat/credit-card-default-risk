# Model card — Weighted Random Forest

Author: Spandan Sirsat  
Dataset: UCI Default of Credit Card Clients, Taiwan, 2005  
Purpose: historical benchmark / learning demonstration  
Review status: review and personalise before submission.

## Model and target

- Binary target: default in the following month.
- Champion: class-weighted Random Forest, 150 trees, max depth 8, min samples per leaf 20.
- 72 numerical financial/behavioural predictors. Direct demographic attributes, customer ID and target excluded from predictors.
- Sigmoid calibration, classification threshold 0.245 (validation-selected).
- Saved model: `models/credit_risk_model.joblib` (local output; excluded by original Git ignore rule).
- Metadata: `models/model_metadata.json`, scikit-learn version 1.10.0. SHA-256 reported by metadata: `afb2e0be5fe1f6de4e832fa5eba823295e8d165c50e2f4daa6fa6f1346993c3f`.

## Development and test evaluation

Grouped stratification reduces leakage from identical predictor profiles. Five-fold cross-validation compares seven candidates; tuning, calibration and policy selection use training/validation information, with the held-out partition reserved for final performance. Partitions contain 17,994 train, 5,998 validation and 6,008 test records. Test positives: 1,331.

| Metric (held-out, n = 6,008) | Value |
|---|---:|
| ROC-AUC | 0.7959 |
| Average precision | 0.5746 |
| Accuracy | 77.98% |
| Recall | 61.31% |
| Precision | 50.25% |
| F1 | 0.5523 |
| Specificity | 82.72% |
| Brier score | 0.1314 |
| True positives / false positives | 816 / 808 |
| True negatives / false negatives | 3,869 / 515 |

At 0.245 versus 0.50: recall 61.31% versus 36.59%, illustrative cost 2,353 versus 2,729 units, flagged test customers 1,624 versus 684. The choice trades precision for recall. Error-cost units are assumptions, not realised currency losses.

## Explainability

Permutation feature importance and local tree-path contributions complement genuine TreeSHAP. SHAP 0.54.1 explains 72 features for 200 randomly sampled held-out customers (seed 42); additivity was verified against class-1 raw forest output.

| Feature | Mean absolute SHAP |
|---|---:|
| total_delay_6m | 0.028896 |
| max_delay_6m | 0.028319 |
| months_delayed_6m | 0.028219 |

An illustrative selected high-risk customer's waterfall reconstructs a raw forest probability of about 94.1%. These explanations describe the pre-sigmoid output and are not causal explanations. Correlated predictors may share attribution. The global ranking is sample-specific.

## Fairness

Demographic attributes were retained separately to compare outcomes by sex, age, education and marital status. Recorded equal-opportunity gaps: 17.13 percentage points across eligible age groups and 5.57 across sex groups. Omitting direct demographics does not remove indirect proxy signals. Small subgroups require caution. No claim of fairness or suitability for production is made.

## Intended use and exclusions

Use for retrospective model-development education, portfolio monitoring demonstrations and clearly labelled sensitivities. Do not use for production underwriting, individual credit decisions, pricing, regulatory capital or accounting ECL. A contemporary external dataset, temporal validation, recovery data, calibration and fairness review, governance and monitoring would be required for real deployment.

Portfolio predictions mix train, validation and test records; only held-out metrics are independent internal performance estimates. The EAD proxy is the non-negative latest bill; assumed LGD is not an empirically fitted recovery model.

## Evidence

`models/model_metadata.json`; `data/exports/model_test_metrics.csv`; `model_test_policy_comparison.csv`; `model_fairness_gap_summary.csv`; `model_shap_importance.csv`; SHAP and evaluation figures in `docs/evidence/`.
