--31_Department_Wise_Average_Salary

WITH DepartmentSalary AS
(
    SELECT
        Department,
        COUNT(*) AS Total_Employees,
        ROUND(AVG(MonthlyIncome), 2) AS Average_Salary
    FROM HrData
    GROUP BY Department
)
SELECT *
FROM DepartmentSalary
ORDER BY Average_Salary DESC;