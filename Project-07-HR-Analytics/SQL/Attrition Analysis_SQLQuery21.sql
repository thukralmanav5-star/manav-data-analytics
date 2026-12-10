--21_Attrition_By_Job_Role

SELECT
    JobRole,
    COUNT(*) AS Employees_Left
FROM HrData
WHERE Attrition = 'Yes'
GROUP BY JobRole
ORDER BY Employees_Left DESC;