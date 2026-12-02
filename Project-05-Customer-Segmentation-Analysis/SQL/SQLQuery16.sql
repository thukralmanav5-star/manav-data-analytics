--How many customers belong to each segment?

SELECT
    Segment,
    COUNT(*) AS Total_Customers
FROM dbo.customer_rfm_segments
GROUP BY Segment
ORDER BY Total_Customers DESC;