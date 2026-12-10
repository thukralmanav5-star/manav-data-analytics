--29_Highest_Paid_Employee_By_Department

WITH SalaryRanking AS
(
    SELECT
        EmployeeNumber,
        Department,
        JobRole,
        MonthlyIncome,
        RANK() OVER
        (
            PARTITION BY Department
            ORDER BY MonthlyIncome DESC
        ) AS Salary_Rank
    FROM HrData
)
SELECT *
FROM SalaryRanking
WHERE Salary_Rank = 1;
