--How many customers purchased more than once?

WITH CustomerOrders AS
(
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS Total_Orders
    FROM dbo.online_retail_cleaned
    GROUP BY CustomerID
)

SELECT
    CASE
        WHEN Total_Orders = 1 THEN 'One-time Customers'
        ELSE 'Repeat Customers'
    END AS Customer_Type,

    COUNT(*) AS Total_Customers

FROM CustomerOrders
GROUP BY
    CASE
        WHEN Total_Orders = 1 THEN 'One-time Customers'
        ELSE 'Repeat Customers'
    END;