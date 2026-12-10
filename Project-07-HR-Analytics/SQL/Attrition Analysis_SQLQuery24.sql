--24_Attrition_By_Years_At_Company

SELECT
    YearsAtCompany,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left
FROM HrData
GROUP BY YearsAtCompany
ORDER BY YearsAtCompany;