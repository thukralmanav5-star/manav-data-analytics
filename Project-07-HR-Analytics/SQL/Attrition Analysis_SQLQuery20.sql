--20_Attrition_Rate_By_Department

SELECT
    Department,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1.0 ELSE 0 END)
        * 100 / COUNT(*), 2
    ) AS Attrition_Rate
FROM HrData
GROUP BY Department
ORDER BY Attrition_Rate DESC;