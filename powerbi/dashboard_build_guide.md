# Power BI Dashboard Build Guide

## Page 1 — Executive Portfolio Overview
- KPI cards: Total Loans, Total Disbursed KES, Total Collected KES, Total Outstanding KES, Collection Rate %, Default Rate %.
- Line chart: Disbursement Month vs Total Disbursed KES.
- Clustered bar: Total Outstanding KES by Loan Product.
- Donut: Loan count by Loan Status.
- Slicers: Disbursement Date, Region, Loan Product.

## Page 2 — Credit Risk & Collections
- KPI cards: PAR30 Exposure KES, PAR30 Rate %, Average Credit Score.
- Bar chart: Outstanding KES by Risk Band.
- Column chart: Loan count by ageing bucket (Current, 1–30, 31–60, 61–90, 90+).
- Matrix: Region x Loan Product with Loans, Disbursed, Collected, Outstanding.
- Table: Loan ID, Customer ID, Status, Days Past Due, Outstanding, Risk Band.

## Design
Use a clean 16:9 canvas, navy/teal accent palette, restrained labels, KES currency formatting and consistent number formats. Add report page tooltips where useful. Enable cross-filtering and sync Region/Product slicers across pages.

## Publish checklist
- Confirm data types and remove duplicate loan IDs.
- Validate totals against SQL outputs.
- Format KES measures with thousand separators.
- Test slicers and drill-through.
- Save as `powerbi/Kenya_Lending_Portfolio.pbix` locally and publish only if you choose to use Power BI Service.

The PBIX binary is created by Power BI Desktop; this repository includes the data model inputs, DAX, Power Query and build specification needed to create it.
