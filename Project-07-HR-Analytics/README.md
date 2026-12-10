PROJECT 07 — HR ANALYTICS AND EMPLOYEE ATTRITION ANALYSIS

Project Overview

This project focuses on analyzing employee data to understand workforce composition, employee attrition, salary patterns, job satisfaction, and factors that may influence employee retention.

The objective is to transform raw HR data into meaningful business insights using SQL, Python, Excel, and Power BI. The analysis helps identify workforce trends, highlight potential employee retention risks, and support data-driven HR decision-making.

Project Objectives

1. Analyze overall workforce distribution and employee demographics.
2. Measure employee attrition and identify key patterns.
3. Examine attrition across departments, age groups, job roles, and experience levels.
4. Analyze the relationship between overtime and employee attrition.
5. Understand salary distribution and employee satisfaction.
6. Develop an interactive Power BI dashboard for HR performance monitoring.
7. Present actionable recommendations to improve employee retention.

Tools and Technologies

SQL Server — Data exploration, querying, aggregation, and advanced analysis.

Python — Data inspection, data cleaning, exploratory data analysis, and visualization.

Pandas and NumPy — Data manipulation and numerical analysis.

Matplotlib and Seaborn — Data visualization.

Excel — Data review, validation, and spreadsheet analysis.

Power BI — Interactive dashboards, data modeling, DAX measures, and business reporting.

Jupyter Notebook — Python analysis and documentation.

Dataset Information

The project uses an HR Employee Attrition dataset containing 1,470 employee records and 35 columns.

Key attributes include:

Employee demographics
Department and job role
Monthly income
Job satisfaction
Work-life balance
Overtime status
Years at company
Total working experience
Employee attrition status

Project Structure

Dataset/
    Raw/
    Cleaned/

Excel/
    HR-Analytics-Cleaned1.xlsx

SQL/
    01-Data-Exploration.sql
    02-Workforce-Overview.sql
    03-Attrition-Analysis.sql
    04-Advanced-HR-Analysis.sql

Python/
    Notebooks/
        HR-Data-Inspection.ipynb
        HR-Data-Cleaning.ipynb
        HR-Exploratory-Data-Analysis.ipynb

Dashboard/
    HR-Analytics.pbip
    HR-Analytics.Report/
    HR-Analytics.SemanticModel/
    generate_hr_dashboard.py
    requirements.txt

Screenshots/

BUSINESS-INSIGHTS.md

README.md

Analysis Workflow

1. Data Inspection

Reviewed the dataset structure, column names, data types, missing values, duplicate records, and overall data quality.

2. Data Cleaning

Used Python and Pandas to inspect and prepare the dataset for analysis. Created a cleaned dataset for further analysis and reporting.

3. SQL Analysis

Performed workforce analysis, attrition analysis, departmental comparisons, and advanced HR queries using SQL Server.

A total of 37 SQL queries were developed across four analysis files.

4. Python Exploratory Data Analysis

Used Pandas, NumPy, Matplotlib, and Seaborn to explore employee demographics, attrition patterns, income distribution, and workplace factors.

5. Power BI Dashboard Development

Developed an interactive four-page Power BI dashboard with 46 visuals and 12 DAX measures.

Dashboard Pages

Page 1 — HR Executive Overview

Provides a high-level view of employee headcount, active employees, employees who left, attrition rate, and key workforce indicators.

Page 2 — Employee Attrition Analysis

Examines employee attrition across departments, job roles, overtime status, age groups, and other employee characteristics.

Page 3 — Workforce Demographics

Explores workforce composition through age, gender, education, department, and experience-related attributes.

Page 4 — Salary and Employee Satisfaction

Analyzes monthly income, job satisfaction, work-life balance, and other employee experience indicators.

Key Project Metrics

Total Employees: 1,470

Active Employees: 1,233

Employees Who Left: 237

Overall Attrition Rate: 16.12%

Average Employee Age: 36.92 years

Average Monthly Income: 6,502.93

Average Years at Company: 7.01 years

Overtime Employees: 416

Overtime Employee Attrition Rate: 30.53%

Average Job Satisfaction: 2.73

Average Work-Life Balance: 2.76

Average Total Working Experience: 11.28 years

Key Business Findings

The overall employee attrition rate is 16.12%, indicating that employee retention is an important area for HR management.

Employees working overtime have an attrition rate of 30.53%, highlighting overtime as an important area for further investigation.

The average employee tenure is approximately seven years, providing a useful baseline for understanding workforce experience and retention.

Job satisfaction and work-life balance scores provide additional indicators for evaluating employee experience.

Detailed findings and recommendations are available in BUSINESS-INSIGHTS.md.

Business Recommendations

Monitor overtime levels and evaluate workload distribution across teams.

Investigate departments and job roles with comparatively higher attrition.

Strengthen employee engagement and satisfaction initiatives.

Review compensation structures across job levels and departments.

Use regular workforce analytics to monitor retention trends and support HR planning.

Project Outcomes

Built an end-to-end HR analytics workflow combining SQL, Python, Excel, and Power BI.

Developed 37 SQL queries for workforce and attrition analysis.

Performed data inspection, cleaning, and exploratory analysis using Python.

Created a four-page Power BI dashboard containing 46 visuals and 12 DAX measures.

Translated employee data into measurable HR insights and business recommendations.

Author

Manav Thukral

Data Analyst Portfolio Project

Skills: SQL | Python | Excel | Power BI | Data Cleaning | Exploratory Data Analysis | DAX | Business Intelligence
