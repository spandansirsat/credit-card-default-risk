# Credit Card Default Risk Analysis

**Spandan Sirsat | Historical Taiwan credit card benchmark (2005)**

> This case study uses the public historical Taiwan credit card
> benchmark dataset, not HDFC Bank customer data. It is an educational
> portfolio risk monitoring demonstration, not a production lending system.

## Objective

Explore repayment behaviour and default risk, develop and independently evaluate a predictive model, and present portfolio-level risk and illustrative expected-loss scenarios in Power BI.

## Dataset and reproducibility

**Dataset citation:** Yeh, I. (2009). Default of Credit Card Clients
[Dataset]. UCI Machine Learning Repository.

- DOI: https://doi.org/10.24432/C55S3H
- Dataset licence: Creative Commons Attribution 4.0 International (CC BY 4.0)
- Licence URL: https://creativecommons.org/licenses/by/4.0/

The original dataset was transformed through data cleaning, feature
engineering, risk segmentation and predictive modelling.

Source: [UCI Default of Credit Card Clients](https://archive.ics.uci.edu/dataset/350/default+of+credit+card+clients). The original Excel file contains historical Taiwanese credit card records. All monetary amounts are in NT$ (TWD).

Download the source file and put it unchanged in `data/raw/` as `default of credit card clients.xls`. Inspect the dataset's terms and the internship submission rules before publicly redistributing any raw or derived customer-level data. The existing ignore rules exclude raw data, the virtual environment and the trained joblib binary.

Using Python 3.12 in VS Code on Windows, from the project root:

```powershell
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.txt
```

Select this environment as the Jupyter kernel. Run the notebooks in order; model training may take time. The champion model metadata records scikit-learn 1.10.0; SHAP evidence was generated using 0.54.1. Match the saved model's dependency versions when loading its joblib file. Only load model binaries you trust.

| Notebook | Purpose |
|---|---|
| `notebooks/01_ingest_clean.ipynb` | Ingestion, cleaning and feature engineering |
| `notebooks/02_eda.ipynb` | Exploratory analysis and risk segmentation |
| `notebooks/03_load_database.ipynb` | SQLite schema, loading, validation and SQL exports |
| `notebooks/04_modeling.ipynb` | Model selection, threshold, calibration, test evaluation, scoring, fairness and SHAP |

The database comprises six relational tables with 630,000 rows in total. Eight analytical SQL files in `sql/` cover the portfolio, delinquency, utilisation, limit tiers, monthly trends, recent repayment, combined risk and exposure concentration. The processed data, SQL results, model metadata, evaluation metrics and scored datasets are placed under `data/` and `models/`.

## Four-Week Project Breakdown

### Week 1 – Data Cleaning and Feature Engineering

- Data ingestion and validation of 30,000 customer records.
- Data cleaning and preprocessing.
- Repayment behaviour and delinquency feature engineering.
- Credit utilisation and payment ratio analysis.
- Preparation of model-ready datasets.

### Week 2 – Exploratory Data Analysis and SQL

- Exploratory analysis of default patterns.
- Demographic and financial risk analysis.
- Correlation analysis and risk segmentation.
- SQLite relational database containing six tables.
- Database validation and entity relationship diagram.
- Development of eight analytical SQL queries.
- Preparation of model and dashboard exports.

### Week 3 – Machine Learning and Credit Risk Modelling

- Comparison of classification models.
- Random Forest model selection and evaluation.
- Probability calibration and threshold optimisation.
- ROC-AUC, precision, recall and confusion matrix analysis.
- Feature importance and local model explanations.
- Fairness evaluation and decile lift analysis.
- Customer risk scoring and expected loss estimation.

### Week 4 – Power BI and Project Reporting

- Executive Overview dashboard.
- Customer Behaviour and Risk Analysis dashboard.
- Interactive Customer Watchlist.
- Adjustable probability of default threshold.
- Loss Given Default sensitivity scenarios.
- Portfolio KPI reconciliation.
- Preparation of the project report and presentation.

### Final Integration and Verification – 1 January 2027

- Verified SHAP explanations for 200 held-out customers.
- Passed SHAP additivity verification across 72 predictors.
- Generated global importance, beeswarm and waterfall plots.
- Finalised documentation, model card and assumptions log.
- Published the public GitHub repository.
- Published GitHub release v1.0.0.

The weekly sections describe project workstreams and milestones
rather than a reconstructed Git commit timeline.

## Key results

| Measure | Result |
|---|---:|
| Customers | 30,000 |
| Observed defaults | 6,636 (22.12%) |
| Mean estimated portfolio PD | 22.24% |
| Total exposure proxy | NT$1,537,381,257 |
| Illustrative expected loss at 45% LGD | NT$146,515,754.41 |
| Held-out ROC-AUC | 0.7959 |
| Held-out average precision | 0.5746 |
| Held-out recall at 24.5% threshold | 61.31% |
| Held-out precision | 50.25% |

Observed default rate increased from 11.71% among customers with no delayed months to 70.32% among those with six. The very-high risk segment accounts for 11.72% of customers and 43.69% of illustrative expected loss.

The champion is a weighted Random Forest with 150 trees, maximum depth 8, minimum leaf size 20 and sigmoid probability calibration. The model uses 72 predictors; customer IDs, target and direct demographic variables are excluded. The grouped train/validation/test split contains 17,994 / 5,998 / 6,008 customers. The classification threshold of 0.245 was selected on validation data and applied to the independent test set. Illustrative test error cost changed from 2,729 to 2,353 units relative to a 0.50 cutoff.

TreeSHAP (200 randomly sampled held-out customers, seed 42) ranked total delay, maximum delay and months delayed as the leading features. Additivity passed. The explanations concern uncalibrated Random Forest probabilities, not causal effects. See `docs/evidence/w3_shap_global_importance.png`, `w3_shap_beeswarm.png` and `w3_shap_local_waterfall.png`.

## Power BI

Open `Credit_Risk_Dashboard.pbix` in Power BI Desktop. If refreshing from a different computer, update the source file paths to the local project exports.

- **Executive Overview:** portfolio KPIs, customer risk distribution, observed default and expected loss by risk band.
- **Risk Analysis:** repayment delays, credit utilisation, credit limit tiers and monthly billing/payment trends.
- **Customer Watchlist:** adjustable PD threshold and assumed LGD; customer-level risk table, watchlist count and loss scenarios.

At the default watchlist threshold of 70% and LGD of 45%, 1,086 customers are flagged and illustrative watchlist loss is NT$16.42 million. The watchlist threshold differs from the model classification threshold. The portfolio score combines training, validation and test customers, whereas the independent evaluation uses only held-out customers.

Expected loss is illustrative: sum of calibrated PD × non-negative latest bill amount (exposure proxy) × assumed LGD. This is neither realised loss nor a validated regulatory expected-loss estimate.

## Documentation

- [Updated project report](docs/Spandan_Sirsat_Credit_Risk_Project_Report_Updated.pdf)
- [Updated presentation](docs/Spandan_Sirsat_Credit_Risk_Presentation_Updated.pptx)
- [Data dictionary](docs/data_dictionary.md)
- [ERD](docs/evidence/credit_risk_erd.png)
- [Model card](docs/MODEL_CARD.md)
- [Assumptions log](docs/ASSUMPTIONS_LOG.md)

![Entity relationship diagram](docs/evidence/credit_risk_erd.png)

## Limitations and responsible use

Historical data from 2005 do not establish performance for present-day Indian banking portfolios. Internal held-out evaluation is not external or temporal validation. Group differences, including equal-opportunity gaps of 17.13 percentage points across eligible age groups and 5.57 across sex groups, require further investigation. The exposure and LGD assumptions are simplified; this project is not suitable for automated underwriting or individual lending decisions.

## AI assistance and author review

## AI Assistance

ChatGPT was used as a supporting tool for technical guidance,
debugging, troubleshooting and documentation support during
project development.

I executed the project workflows, reviewed the results and
validated the outputs.

**Publication/submission:** confirm the original PRD, permission to share data and artefacts, dashboard interaction checks and the genuine commit/release requirements before claiming completion.
