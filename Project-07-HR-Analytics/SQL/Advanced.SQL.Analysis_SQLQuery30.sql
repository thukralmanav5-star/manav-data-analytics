--30_Top_3_Highest_Paid_Employees_By_Department

WITH SalaryRanking AS
(
    SELECT
        EmployeeNumber,
        Department,
        JobRole,
        MonthlyIncome,
        ROW_NUMBER() OVER
        (
            PARTITION BY Department
            ORDER BY MonthlyIncome DESC, EmployeeNumber
        ) AS Salary_Rank
    FROM HrData
)
SELECT *
FROM SalaryRanking
WHERE Salary_Rank <= 3
ORDER BY Department, Salary_Rank;