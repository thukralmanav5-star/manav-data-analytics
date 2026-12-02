--Which customers spend more than the average customer?

SELECT
    CustomerID,
    ROUND(SUM(TotalPrice), 2) AS Customer_Revenue
FROM dbo.online_retail_cleaned
GROUP BY CustomerID
HAVING SUM(TotalPrice) >
(
    SELECT AVG(Customer_Revenue)
    FROM
    (
        SELECT
            SUM(TotalPrice) AS Customer_Revenue
        FROM dbo.online_retail_cleaned
        GROUP BY CustomerID
    ) AS CustomerTotals
)
ORDER BY Customer_Revenue DESC;