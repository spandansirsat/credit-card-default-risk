# Assumptions and limitations log

Historical Taiwan benchmark, 2005. Review and personalise before submission.

| ID | Decision / assumption | Basis and implication |
|---|---|---|
| A01 | Benchmark only, TWD/NT$ | Historical 30,000 customer records; not HDFC or contemporary Indian records. |
| A02 | Target = next-month binary default | Observed historical default proportion is 22.12%; not a long-horizon hazard estimate. |
| A03 | Undocumented categorical codes regrouped | Education 0/5/6 and marital status 0 consolidated; extreme financial values retained. |
| A04 | Repeated feature profiles retained | Distinct customers retained; group partitioning limits leakage between splits. |
| A05 | Direct demographics, ID and outcome excluded from inputs | Fairness attributes used separately; potential proxies remain. |
| A06 | Grouped train/validation/test split | 17,994 / 5,998 / 6,008. No external or temporal validation. |
| A07 | Weighted RF and sigmoid calibration | Champion selected using internal CV and validation; calibration may drift in another population. |
| A08 | Cost-sensitive threshold = 0.245 | Selected on validation using assumed asymmetric error costs; costs are relative units, not realised NT$. |
| A09 | Watchlist threshold = 0.70 | Separate adjustable monitoring cutoff; at 70% and 45% LGD the watchlist has 1,086 customers. |
| A10 | Risk-band boundaries at 0.10, 0.245 and 0.50 | Model-defined categories; not bank-approved credit grades. |
| A11 | Exposure proxy = non-negative latest bill | Omits undrawn credit and other exposure components; not contractual EAD. |
| A12 | Assumed LGD 45%, sensitivities 30% and 60% | Illustrative values only; no observed recovery/severity model. |
| A13 | Expected loss = sum(PD × EAD proxy × LGD) | Portfolio base NT$146.52M; not a realised or regulatory accounting loss. |
| A14 | Full portfolio scores mix sample partitions | Descriptive portfolio analyses; do not treat them as independent generalisation metrics. |
| A15 | SHAP on 200 held-out customers, seed 42 | Explains raw, pre-calibration forest probabilities. Absolute feature contributions describe the sample, not causes. |
| A16 | Fairness group comparisons | Exclusion of demographics alone does not establish fairness; gaps require further validation. |
| A17 | Reproducibility of saved binaries | Match training dependency versions; load only trusted local joblib files. |
| A18 | Publication and release | Check data and internship sharing rules. Do not publish restricted inputs, credentials or a virtual environment. Record only genuine commits. |

Source: notebook outputs, model metadata, model metrics and scored portfolio exports, updated project report and Power BI report. Check original PRD for final acceptance criteria.
