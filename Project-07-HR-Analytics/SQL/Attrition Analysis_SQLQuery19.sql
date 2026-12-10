--19__Attrition_By_Department

SELECT COUNT(*) AS Total_Employee,
Attrition
FROM HrData
GROUP BY Attrition
ORDER BY Total_Employee DESC