--33_Department_Attrition_Ranking

WITH DepartmentAttrition AS
(
    SELECT
        Department,
        COUNT(*) AS Total_Employees,
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Employees_Left,
        ROUND(
            SUM(CASE WHEN Attrition = 'Yes' THEN 1.0 ELSE 0 END)
            * 100 / COUNT(*), 2
        ) AS Attrition_Rate
    FROM HrData
    GROUP BY Department
),
RankedDepartments AS
(
    SELECT
        *,
        DENSE_RANK() OVER
        (
            ORDER BY Attrition_Rate DESC
        ) AS Attrition_Rank
    FROM DepartmentAttrition
)
SELECT *
FROM RankedDepartments
ORDER BY Attrition_Rank;