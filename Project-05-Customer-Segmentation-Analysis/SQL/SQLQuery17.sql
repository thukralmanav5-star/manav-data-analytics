--Is monthly revenue increasing or decreasing?

WITH MonthlySales AS
(
    SELECT
        YEAR(InvoiceDate) AS Sales_Year,
        MONTH(InvoiceDate) AS Sales_Month,
        SUM(TotalPrice) AS Monthly_Revenue
    FROM dbo.online_retail_cleaned
    GROUP BY
        YEAR(InvoiceDate),
        MONTH(InvoiceDate)
),

RevenueGrowth AS
(
    SELECT
        Sales_Year,
        Sales_Month,
        Monthly_Revenue,

        LAG(Monthly_Revenue) OVER (
            ORDER BY Sales_Year, Sales_Month
        ) AS Previous_Month_Revenue

    FROM MonthlySales
)

SELECT
    Sales_Year,
    Sales_Month,
    ROUND(Monthly_Revenue, 2) AS Monthly_Revenue,
    ROUND(Previous_Month_Revenue, 2) AS Previous_Month_Revenue,

    ROUND(
        (Monthly_Revenue - Previous_Month_Revenue) * 100.0 /
        NULLIF(Previous_Month_Revenue, 0), 2
    ) AS Growth_Percentage

FROM RevenueGrowth
ORDER BY Sales_Year, Sales_Month;