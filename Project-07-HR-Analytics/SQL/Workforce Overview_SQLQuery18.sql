--18_Employee_Count_By_Job_Role

SELECT COUNT(*) AS Total_Employee,
JobRole
FROM HrData
GROUP BY JobRole
ORDER BY Total_Employee DESC