SELECT TOP 20
    r.CustomerID,
    r.Recency,
    r.Frequency,
    r.Monetary,
    r.Segment,
    SUM(t.TotalPrice) AS Transaction_Revenue

FROM dbo.customer_rfm_segments AS r

INNER JOIN dbo.online_retail_cleaned AS t
    ON r.CustomerID = t.CustomerID

GROUP BY
    r.CustomerID,
    r.Recency,
    r.Frequency,
    r.Monetary,
    r.Segment

ORDER BY Transaction_Revenue DESC;