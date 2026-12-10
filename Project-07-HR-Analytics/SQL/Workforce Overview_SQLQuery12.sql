--12_Employees_Left

SELECT
COUNT(*) AS Active_Left
FROM HrData
WHERE Attrition = 'Yes'