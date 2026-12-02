--What percentage of customers are repeat purchasers?

WITH CustomerOrders AS
(
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS Total_Orders
    FROM dbo.online_retail_cleaned
    GROUP BY CustomerID
)

SELECT
    COUNT(*) AS Total_Customers,

    SUM(
        CASE WHEN Total_Orders > 1 THEN 1 ELSE 0 END
    ) AS Repeat_Customers,

    ROUND(
        SUM(CASE WHEN Total_Orders > 1 THEN 1.0 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Repeat_Customer_Percentage

FROM CustomerOrders;