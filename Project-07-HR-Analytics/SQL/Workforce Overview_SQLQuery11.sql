--11_Active_Employees

SELECT
COUNT(*) AS Active_Employees
FROM HrData
WHERE Attrition = 'No'