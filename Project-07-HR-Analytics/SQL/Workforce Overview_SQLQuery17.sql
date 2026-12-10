--17_Employee_Count_By_Gender

SELECT COUNT(*) AS Total_Employee,
Gender
FROM HrData
GROUP BY Gender
ORDER BY Total_Employee DESC