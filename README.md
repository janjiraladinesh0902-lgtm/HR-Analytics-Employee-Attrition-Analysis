# HR Analytics – Employee Attrition Analysis

## Project Overview
This project analyzes employee attrition to identify workforce patterns and factors associated with employees leaving an organization.

The project uses MySQL for data cleaning, querying, and analysis, and Power BI for interactive data visualization and dashboard development.

## Business Problem
Employee attrition can affect organizational productivity, recruitment costs, and workforce stability.

The objective of this project is to analyze employee data, understand attrition patterns across different employee groups, and identify areas that may require management attention.

## Tools & Technologies
- MySQL 8.0.46
- MySQL Workbench
- Power BI Desktop
- DAX
- Microsoft Excel / CSV

## Dataset
IBM HR Analytics Employee Attrition & Performance Dataset.

- Total employee records: 1,470
- Original dataset columns: 35
- Columns used for analysis: 32
- Attrition cases: 237
- Employees who stayed: 1,233

Dataset source: https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset

## Project Workflow
1. Imported the HR dataset into MySQL.
2. Created the database and employee attrition table.
3. Performed data validation and exploratory analysis.
4. Used SQL queries, joins, aggregations, subqueries, CTEs, and window functions.
5. Connected MySQL to Power BI.
6. Created DAX measures and calculated columns.
7. Developed a five-page HR Analytics dashboard.

## Key Findings
- Overall employee attrition rate: 16.12%.
- Sales department had an attrition rate of 20.63%.
- Employees working overtime had an attrition rate of 30.53%.
- Employees below 25 years had the highest age-group attrition rate at 39.18%.
- Sales Representatives had the highest job-role attrition rate at 39.76%.
- Average monthly income was lower among employees who left than among employees who stayed.

## Power BI Dashboard
The dashboard contains five pages:

1. HR Overview
2. Employee Insights
3. Salary & Experience Analysis
4. Comparison Analysis
5. Attrition Analysis

## Project Structure
- SQL_Scripts – SQL analysis queries
- PowerBI_Dashboard – Power BI report
- Dataset – Original CSV dataset
- Documentation – Supporting project documentation
- Screenshots – Dashboard screenshots

## Conclusion
This project demonstrates how SQL and Power BI can be used together to analyze HR data, identify employee attrition patterns, and communicate business insights through data visualization.

**Note:** The findings represent associations in the available dataset and do not establish causal relationships.

## 📊 POWER BI DASHBOARD PREVIEW

### PAGE 1 – HR OVERVIEW
![HR Overview](Screenshots/Screenshot%202026-12-25%20131205.png)

### PAGE 2 – EMPLOYEE INSIGHTS
![Employee Insights](Screenshots/Screenshot%202026-12-25%20131244.png)

### PAGE 3 – SALARY & EXPERIENCE
![Salary and Experience](Screenshots/Screenshot%202026-12-25%20131310.png)

### PAGE 4 – COMPARISON ANALYSIS
![Comparison Analysis](Screenshots/Screenshot%202026-12-25%20131333.png)

### PAGE 5 – ATTRITION ANALYSIS
![Attrition Analysis](Screenshots/Screenshot%202026-12-25%20131402.png)
