USE ml_capstone;
SELECT Churn,
       COUNT(*) AS customers_count,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM customers), 2) AS percent
FROM customers
GROUP BY Churn;

SELECT Contract,
       COUNT(*) AS total_customers,
       SUM(Churn = 'Yes') AS churned,
       ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2) AS churn_rate_percent
FROM customers
GROUP BY Contract
ORDER BY churn_rate_percent DESC;

SELECT Churn,
       COUNT(*) AS customers_count,
       ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charges,
       MIN(MonthlyCharges) AS min_monthly_charges,
       MAX(MonthlyCharges) AS max_monthly_charges
FROM customers
GROUP BY Churn;

SELECT PaymentMethod,
       COUNT(*) AS total_customers,
       SUM(Churn = 'Yes') AS churned,
       ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2) AS churn_rate_percent
FROM customers
GROUP BY PaymentMethod
ORDER BY churn_rate_percent DESC;

SELECT CASE
         WHEN tenure <= 12 THEN '0-12 months'
         WHEN tenure <= 24 THEN '13-24 months'
         WHEN tenure <= 48 THEN '25-48 months'
         ELSE '49+ months'
       END AS tenure_group,
       COUNT(*) AS total_customers,
       ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2) AS churn_rate_percent
FROM customers
GROUP BY tenure_group
ORDER BY MIN(tenure);