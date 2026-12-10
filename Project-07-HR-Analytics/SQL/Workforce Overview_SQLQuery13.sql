--13_Overall_Attrition_Rate

SELECT
    COUNT(CASE WHEN Attrition = 'Yes' THEN 1 END) * 100.0
    / COUNT(*) AS Overall_Attrition_Rate
FROM HrData;