--Top 10 highest-spending customers

SELECT TOP 10
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS Total_Orders,
    ROUND(SUM(TotalPrice), 2) AS Total_Revenue
FROM dbo.online_retail_cleaned
GROUP BY CustomerID
ORDER BY Total_Revenue DESC;