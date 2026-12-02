-- 1. Total revenue
SELECT
    ROUND(SUM(TotalPrice), 2) AS Total_Revenue
FROM dbo.online_retail_cleaned;