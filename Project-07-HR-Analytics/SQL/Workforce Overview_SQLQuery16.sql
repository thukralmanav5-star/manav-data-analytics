--16_Employee_Count_By_Department

SELECT COUNT(*) AS Total_Employee,
Department
FROM HrData
GROUP BY Department
ORDER BY Total_Employee DESC