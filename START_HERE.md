# HDFC credit card risk project: learning workspace

This is a blank learning scaffold, not completed internship work. Follow the original PRD; do not submit this scaffold as finished work.
Suggested tool path: SQLite + Power BI Desktop. Confirm with your mentor if you have already chosen another path.

## First session
1. Download the official UCI dataset: https://archive.ics.uci.edu/dataset/350/default+of+credit+card+clients
2. Extract the original .xls into data/raw. Keep the raw file unchanged.
3. Open this folder in VS Code. Install Python and Jupyter extensions if needed.
4. Create a Python environment: python -m venv .venv
5. On Windows, use .venv\Scripts\python.exe -m pip install -r requirements.txt
6. In VS Code select .venv as the notebook kernel; open notebooks/01_ingest_clean.ipynb.
7. Read PRD section 6.2, type and run its supplied ingestion example, and inspect the results.
8. Verify 30,000 rows and 25 original columns, unique IDs, binary outcome and roughly 22% defaults. Record the actual values and checksum.
9. Save your actual evidence as docs/evidence/w1_load_check.png. Make your first real Git commit.

## Key cautions
- Data is Taiwan, 2005, currency NT$, not actual HDFC customer records.
- No target or IDs in model features. SEX is for fairness checks only.
- Learn preprocessing and resampling inside the training folds. Test data remains untouched until the final evaluation.
- Select threshold on validation predictions, not on test results.
- Dashboard threshold (default 70%) is distinct from the cost-selected operating threshold; label both.
- PRD requires at least 15 genuine commits over four weeks. Do not backdate or invent evidence.
- AI is allowed for learning/debugging only; record its use in your own README.
