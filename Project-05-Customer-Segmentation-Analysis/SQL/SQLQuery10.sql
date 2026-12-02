--Monthly Revenue

SELECT
    YEAR(InvoiceDate) AS Sales_Year,
    MONTH(InvoiceDate) AS Sales_Month,
    ROUND(SUM(TotalPrice), 2) AS Monthly_Revenue
FROM dbo.online_retail_cleaned
GROUP BY
    YEAR(InvoiceDate),
    MONTH(InvoiceDate)
ORDER BY
    Sales_Year,
    Sales_Month;