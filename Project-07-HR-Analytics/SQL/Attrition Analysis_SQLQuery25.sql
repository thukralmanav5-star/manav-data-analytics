--25_Attrition_By_Years_In_Current_Role

SELECT
    YearsInCurrentRole,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left
FROM HrData
GROUP BY YearsInCurrentRole
ORDER BY YearsInCurrentRole;