--32_Employee_Salary_vs_Department_Average

SELECT
    EmployeeNumber,
    Department,
    JobRole,
    MonthlyIncome,
    ROUND(
        AVG(MonthlyIncome) OVER(PARTITION BY Department), 2
    ) AS Department_Average_Salary,
    ROUND(
        MonthlyIncome - AVG(MonthlyIncome) OVER(PARTITION BY Department), 2
    ) AS Salary_Difference
FROM HrData
ORDER BY Department, MonthlyIncome DESC;