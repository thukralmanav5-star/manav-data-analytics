--Total Unique Customers

SELECT
    COUNT(DISTINCT CustomerID) AS Total_Customers
FROM dbo.online_retail_cleaned;