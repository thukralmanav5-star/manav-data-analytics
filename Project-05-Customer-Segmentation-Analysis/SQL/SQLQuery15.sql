--Which customer segment generates the highest revenue?


SELECT
    r.Segment,
    COUNT(DISTINCT r.CustomerID) AS Total_Customers,
    ROUND(SUM(t.TotalPrice), 2) AS Total_Revenue,
    ROUND(
        SUM(t.TotalPrice) * 100.0 /
        (SELECT SUM(TotalPrice)
         FROM dbo.online_retail_cleaned), 2
    ) AS Revenue_Percentage
FROM dbo.customer_rfm_segments AS r
INNER JOIN dbo.online_retail_cleaned AS t
    ON r.CustomerID = t.CustomerID
GROUP BY r.Segment
ORDER BY Total_Revenue DESC;