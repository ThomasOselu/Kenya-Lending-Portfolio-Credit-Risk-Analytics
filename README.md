# Kenya Lending Portfolio & Credit Risk Analytics
**End-to-end Excel | SQL | Python | Power BI portfolio project**

A realistic, fully synthetic dataset for a fictional Kenyan lender. The project analyses loan growth, collections, outstanding exposure, delinquency and borrower risk. All amounts are in KES. No real customer information is used.

## Business questions
1. How much has the lender disbursed, collected and left outstanding?
2. Which products and regions contribute the most exposure?
3. What share of loans are defaulted or more than 30 days past due?
4. How does portfolio risk vary by credit-score band?
5. How have monthly disbursements changed?

## Repository structure
- `data/loan_portfolio.csv` — synthetic loan-level dataset (650 records).
- `excel/portfolio_analysis.xlsx` — workbook for exploration and pivot analysis (download from the project release/working folder when supplied).
- `sql/analysis.sql` — SQLite-compatible quality checks, KPIs, segmentation and trends.
- `python/analysis.py` — pandas EDA and chart generation.
- `powerbi/measures.dax` — DAX measures.
- `powerbi/power_query.m` — Power Query transformation.
- `powerbi/dashboard_build_guide.md` — report layout and build instructions.

## Tools
Excel (Power Query, PivotTables, charts), SQLite, Python (pandas, matplotlib, seaborn), Power BI Desktop (Power Query, DAX, interactive report).

## Quick start
1. Download/clone this repository.
2. Open `data/loan_portfolio.csv` in Excel; convert the range to a table and create PivotTables by product, region and risk band.
3. Import the CSV into SQLite as `loan_portfolio_raw`, then run `sql/analysis.sql`.
4. Install dependencies: `pip install -r requirements.txt`.
5. Run `python python/analysis.py` from the repository root.
6. In Power BI Desktop, Get Data → Text/CSV → select the CSV. Apply the steps in `powerbi/power_query.m`, create measures from `powerbi/measures.dax`, and follow the dashboard guide.

## KPI definitions
- Collection rate = amount collected / total disbursed (simple portfolio-level proxy).
- Default rate = defaulted loans / total loans.
- PAR30 exposure = outstanding balance on loans more than 30 days past due.
- Risk bands are synthetic segments derived from credit score: High below 580, Medium 580–679, Low 680+.

## Important assumptions
This is simulated training data, not a real lender's book. It is designed for demonstrating analytical workflow, not for making actual credit decisions. The generated dates span 2025–2026. Loan status, paid amounts, days past due and credit scores are synthetic. The dataset is loan-level; customers may have more than one loan.

## Suggested portfolio narrative
"I built an end-to-end lending analytics solution using Excel, SQL, Python and Power BI. I cleaned and validated 650 synthetic loan records, developed portfolio KPIs and delinquency segmentation, analysed product and regional exposure, and designed an interactive dashboard to support collections and credit-risk monitoring."

## Author
Thomas Oselu — Data Analytics Portfolio
