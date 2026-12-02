--Revenue ranking using a Window Function

SELECT
    CustomerID,
    ROUND(SUM(TotalPrice), 2) AS Total_Revenue,

    RANK() OVER (
        ORDER BY SUM(TotalPrice) DESC
    ) AS Customer_Rank

FROM dbo.online_retail_cleaned
GROUP BY CustomerID
ORDER BY Customer_Rank;