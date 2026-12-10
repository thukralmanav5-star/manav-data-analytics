--28_Employees_Above_Department_Average

SELECT
    EmployeeNumber,
    Department,
    JobRole,
    MonthlyIncome
FROM HrData AS E
WHERE MonthlyIncome >
(
    SELECT AVG(MonthlyIncome)
    FROM HrData AS D
    WHERE D.Department = E.Department
)
ORDER BY Department, MonthlyIncome DESC;