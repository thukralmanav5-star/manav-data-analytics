--Total Orders

SELECT
    COUNT(DISTINCT InvoiceNo) AS Total_Orders
FROM dbo.online_retail_cleaned;