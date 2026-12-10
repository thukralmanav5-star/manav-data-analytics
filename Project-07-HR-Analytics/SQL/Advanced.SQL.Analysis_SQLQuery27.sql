--27_Employees_Above_Average_Salary

SELECT
    EmployeeNumber,
    Age,
    Department,
    JobRole,
    MonthlyIncome
FROM HrData
WHERE MonthlyIncome >
(
    SELECT AVG(MonthlyIncome)
    FROM HrData
)
ORDER BY MonthlyIncome DESC;