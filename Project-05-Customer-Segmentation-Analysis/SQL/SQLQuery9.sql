--Revenue by Country

SELECT
    Country,
    ROUND(SUM(TotalPrice), 2) AS Total_Revenue
FROM dbo.online_retail_cleaned
GROUP BY Country
ORDER BY Total_Revenue DESC;