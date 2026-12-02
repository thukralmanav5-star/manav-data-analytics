--Who are the highest-value customers?

WITH CustomerRevenue AS
(
    SELECT
        CustomerID,
        SUM(TotalPrice) AS Total_Revenue
    FROM dbo.online_retail_cleaned
    GROUP BY CustomerID
)

SELECT
    CustomerID,
    ROUND(Total_Revenue, 2) AS Total_Revenue,

    RANK() OVER (
        ORDER BY Total_Revenue DESC
    ) AS Revenue_Rank,

    DENSE_RANK() OVER (
        ORDER BY Total_Revenue DESC
    ) AS Dense_Revenue_Rank

FROM CustomerRevenue
ORDER BY Revenue_Rank;