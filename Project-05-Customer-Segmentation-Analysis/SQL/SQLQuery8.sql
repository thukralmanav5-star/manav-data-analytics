--Average Order Value (AOV)

SELECT
    ROUND(
        SUM(TotalPrice) / COUNT(DISTINCT InvoiceNo), 2
    ) AS Average_Order_Value
FROM dbo.online_retail_cleaned;