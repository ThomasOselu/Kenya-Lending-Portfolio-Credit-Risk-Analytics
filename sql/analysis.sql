-- Kenya Lending Portfolio & Credit Risk Analytics
-- SQLite-compatible. Import data/loan_portfolio.csv as loan_portfolio_raw.

CREATE TABLE IF NOT EXISTS loan_portfolio AS
SELECT * FROM loan_portfolio_raw;

-- 1. Quality checks
SELECT COUNT(*) AS rows_loaded,
       COUNT(DISTINCT loan_id) AS unique_loans,
       SUM(CASE WHEN principal_kes <= 0 THEN 1 ELSE 0 END) AS invalid_principal
FROM loan_portfolio;

-- 2. Portfolio KPI summary
SELECT COUNT(*) AS total_loans,
       SUM(principal_kes) AS total_disbursed_kes,
       SUM(amount_paid_kes) AS total_collected_kes,
       SUM(outstanding_kes) AS total_outstanding_kes,
       ROUND(100.0*SUM(CASE WHEN loan_status='Defaulted' THEN 1 ELSE 0 END)/COUNT(*),2) AS default_rate_pct,
       ROUND(100.0*SUM(CASE WHEN days_past_due>30 THEN 1 ELSE 0 END)/COUNT(*),2) AS par30_loan_rate_pct
FROM loan_portfolio;

-- 3. Performance by product and region
SELECT loan_product, region, COUNT(*) AS loans,
       SUM(principal_kes) AS disbursed_kes,
       SUM(amount_paid_kes) AS collected_kes,
       SUM(outstanding_kes) AS outstanding_kes
FROM loan_portfolio
GROUP BY loan_product, region
ORDER BY disbursed_kes DESC;

-- 4. Risk segmentation
SELECT risk_band, COUNT(*) AS loans,
       ROUND(AVG(credit_score),0) AS avg_credit_score,
       SUM(outstanding_kes) AS exposure_kes,
       ROUND(100.0*SUM(CASE WHEN loan_status='Defaulted' THEN 1 ELSE 0 END)/COUNT(*),2) AS default_rate_pct
FROM loan_portfolio GROUP BY risk_band ORDER BY exposure_kes DESC;

-- 5. PAR ageing
SELECT CASE WHEN days_past_due=0 THEN 'Current'
            WHEN days_past_due BETWEEN 1 AND 30 THEN '1-30 days'
            WHEN days_past_due BETWEEN 31 AND 60 THEN '31-60 days'
            WHEN days_past_due BETWEEN 61 AND 90 THEN '61-90 days'
            ELSE '90+ days' END AS ageing_bucket,
       COUNT(*) AS loans, SUM(outstanding_kes) AS exposure_kes
FROM loan_portfolio GROUP BY ageing_bucket;

-- 6. Monthly disbursement trend
SELECT substr(disbursement_date,1,7) AS disbursement_month,
       COUNT(*) AS loans, SUM(principal_kes) AS disbursed_kes
FROM loan_portfolio GROUP BY disbursement_month ORDER BY disbursement_month;
