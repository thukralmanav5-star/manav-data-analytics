--26_Department_Attrition_Summary

SELECT
    A.Department,
    A.Total_Employees,
    B.Employees_Left,
    ROUND(B.Employees_Left * 100.0 / A.Total_Employees, 2) AS Attrition_Rate
FROM
(
    SELECT
        Department,
        COUNT(*) AS Total_Employees
    FROM HrData
    GROUP BY Department
) AS A
INNER JOIN
(
    SELECT
        Department,
        COUNT(*) AS Employees_Left
    FROM HrData
    WHERE Attrition = 'Yes'
    GROUP BY Department
) AS B
ON A.Department = B.Department;