create database hr_analytics;
use hr_analytics;
select version();

create table hr_employee_attrition(
Age int not null,
Attrition varchar(20) not null,
BusinessTravel varchar(30),
DailyRate int,
Department varchar(50) not null,
DistanceFromHome int not null,
Education int,
EducationField varchar(50),
EmployeeNumber int not null primary key,
EnvironmentSatisfaction int not null,
Gender varchar(20) not null,
HourlyRate int,
JobInvolvement int,
JobLevel int,
JobRole varchar(30),
JobSatisfaction int,
MaritalStatus varchar(50),
MonthlyIncome int not null,
MonthlyRate int,
NumCompaniesWorked int,
OverTime varchar(10),
PercentSalaryHike int,
PerformanceRating int,
RelationshipSatisfaction int,
StockOptionLevel int,
TotalWorkingYears int,
TrainingTimesLastYear int,
WorkLifeBalance int,
YearsAtCompany int,
YearsInCurrentRole int,
YearsSinceLastPromotion int,
YearsWithCurrManager int,

constraint chk_age
	check (age>0),
    
constraint chk_attrition
	check (attrition in ('Yes','No')),
    
 CONSTRAINT chk_gender
        CHECK (Gender IN ('Male', 'Female')),

CONSTRAINT chk_overtime
        CHECK (OverTime IN ('Yes', 'No')),

CONSTRAINT chk_income
        CHECK (MonthlyIncome > 0)
);

desc hr_employee_attrition;

SHOW CREATE TABLE hr_employee_attrition;

select * from hr_employee_attrition
order by age desc
limit 10;

select count(*) from hr_employee_attrition;

select count(*) as total_records,
count(distinct EmployeeNumber) as unique_employees
from hr_employee_attrition;

select count(*) as total_records,
count(Age) as age_available,
count(Department) as dept_available,
count(MonthlyIncome) as income_available,
count(Attrition) as attrition_available
from hr_employee_attrition;

select EmployeeNumber,count(*) as Occurences
from hr_employee_attrition
group by EmployeeNumber
Having count(*) > 1;

select Attrition,count(*) as employee_count
from hr_employee_attrition
group by Attrition;

SELECT
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS attrition_rate
FROM hr_employee_attrition;

SELECT
    Department,
    COUNT(*) AS total_employees,
    SUM(CASE
        WHEN Attrition = 'Yes' THEN 1
        ELSE 0
    END) AS employees_left,
    ROUND(
        SUM(CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY Department
ORDER BY attrition_rate DESC;

SELECT
    OverTime,
    COUNT(*) AS total_employees,
    SUM(CASE
        WHEN Attrition = 'Yes' THEN 1
        ELSE 0
    END) AS employees_left,
    ROUND(
        SUM(CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END) * 100.0 / COUNT(*), 2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY OverTime
ORDER BY attrition_rate DESC;

SELECT
    Attrition,
    COUNT(*) AS employee_count,
    ROUND(AVG(MonthlyIncome), 2) AS average_monthly_income,
    MIN(MonthlyIncome) AS minimum_income,
    MAX(MonthlyIncome) AS maximum_income
FROM hr_employee_attrition
GROUP BY Attrition;

SELECT
    Department,
    COUNT(*) AS total_employees,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM hr_employee_attrition),
        2
    ) AS employee_percentage
FROM hr_employee_attrition
GROUP BY Department
ORDER BY total_employees DESC;

SELECT
    Gender,
    COUNT(*) AS total_employees,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM hr_employee_attrition),
        2
    ) AS employee_percentage
FROM hr_employee_attrition
GROUP BY Gender
ORDER BY total_employees DESC;

SELECT
    Gender,
    COUNT(*) AS total_employees,
    SUM(
        CASE
            WHEN Attrition = 'Yes' THEN 1
            ELSE 0
        END
    ) AS employees_left,
    ROUND(
        SUM(
            CASE
                WHEN Attrition = 'Yes' THEN 1
                ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY Gender
ORDER BY attrition_rate DESC;

SELECT
    CASE
        WHEN Age < 25 THEN 'Under 25'
        WHEN Age BETWEEN 25 AND 34 THEN '25-34'
        WHEN Age BETWEEN 35 AND 44 THEN '35-44'
        WHEN Age BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55 and above'
    END AS age_group,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY age_group
ORDER BY
    CASE age_group
        WHEN 'Under 25' THEN 1
        WHEN '25-34' THEN 2
        WHEN '35-44' THEN 3
        WHEN '45-54' THEN 4
        ELSE 5
    END;
    
    SELECT
    EducationField,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY EducationField
ORDER BY attrition_rate DESC;

SELECT
    JobRole,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY JobRole
ORDER BY attrition_rate DESC;

SELECT
    JobSatisfaction,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY JobSatisfaction
ORDER BY JobSatisfaction;

SELECT
    WorkLifeBalance,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY WorkLifeBalance
ORDER BY WorkLifeBalance;

SELECT
    CASE
        WHEN YearsAtCompany BETWEEN 0 AND 2 THEN '0-2 years'
        WHEN YearsAtCompany BETWEEN 3 AND 5 THEN '3-5 years'
        WHEN YearsAtCompany BETWEEN 6 AND 10 THEN '6-10 years'
        WHEN YearsAtCompany BETWEEN 11 AND 20 THEN '11-20 years'
        ELSE 'More than 20 years'
    END AS tenure_group,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY tenure_group
ORDER BY
    CASE tenure_group
        WHEN '0-2 years' THEN 1
        WHEN '3-5 years' THEN 2
        WHEN '6-10 years' THEN 3
        WHEN '11-20 years' THEN 4
        ELSE 5
    END;
    
    SELECT
    CASE
        WHEN TotalWorkingYears BETWEEN 0 AND 2 THEN '0-2 years'
        WHEN TotalWorkingYears BETWEEN 3 AND 5 THEN '3-5 years'
        WHEN TotalWorkingYears BETWEEN 6 AND 10 THEN '6-10 years'
        WHEN TotalWorkingYears BETWEEN 11 AND 20 THEN '11-20 years'
        ELSE 'More than 20 years'
    END AS experience_group,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY experience_group
ORDER BY
    CASE experience_group
        WHEN '0-2 years' THEN 1
        WHEN '3-5 years' THEN 2
        WHEN '6-10 years' THEN 3
        WHEN '11-20 years' THEN 4
        ELSE 5
    END;
    
    SELECT
    JobLevel,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY JobLevel
ORDER BY JobLevel;

SELECT
    JobLevel,
    COUNT(*) AS total_employees,
    ROUND(AVG(MonthlyIncome), 2) AS average_monthly_income,
    MIN(MonthlyIncome) AS minimum_income,
    MAX(MonthlyIncome) AS maximum_income
FROM hr_employee_attrition
GROUP BY JobLevel
ORDER BY JobLevel;

SELECT
    JobLevel,
    Attrition,
    COUNT(*) AS employee_count,
    ROUND(AVG(MonthlyIncome), 2) AS average_monthly_income
FROM hr_employee_attrition
GROUP BY JobLevel, Attrition
ORDER BY JobLevel, Attrition;

SELECT
    YearsSinceLastPromotion,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY YearsSinceLastPromotion
ORDER BY YearsSinceLastPromotion;

SELECT
    EnvironmentSatisfaction,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY EnvironmentSatisfaction
ORDER BY EnvironmentSatisfaction;

SELECT
    BusinessTravel,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY BusinessTravel
ORDER BY attrition_rate DESC;

SELECT
    MaritalStatus,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY MaritalStatus
ORDER BY attrition_rate DESC;

SELECT
    CASE
        WHEN DistanceFromHome BETWEEN 0 AND 5 THEN '0-5 km'
        WHEN DistanceFromHome BETWEEN 6 AND 10 THEN '6-10 km'
        WHEN DistanceFromHome BETWEEN 11 AND 15 THEN '11-15 km'
        WHEN DistanceFromHome BETWEEN 16 AND 20 THEN '16-20 km'
        ELSE 'More than 20 km'
    END AS distance_group,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY distance_group
ORDER BY
    CASE distance_group
        WHEN '0-5 km' THEN 1
        WHEN '6-10 km' THEN 2
        WHEN '11-15 km' THEN 3
        WHEN '16-20 km' THEN 4
        ELSE 5
    END;
    
    SELECT
    NumCompaniesWorked,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY NumCompaniesWorked
ORDER BY NumCompaniesWorked;

SELECT
    TrainingTimesLastYear,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY TrainingTimesLastYear
ORDER BY TrainingTimesLastYear;

SELECT
    StockOptionLevel,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY StockOptionLevel
ORDER BY StockOptionLevel;

SELECT
    RelationshipSatisfaction,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY RelationshipSatisfaction
ORDER BY RelationshipSatisfaction;

SELECT
    PerformanceRating,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY PerformanceRating
ORDER BY PerformanceRating;

SELECT
    CASE
        WHEN YearsInCurrentRole BETWEEN 0 AND 2 THEN '0-2 Years'
        WHEN YearsInCurrentRole BETWEEN 3 AND 5 THEN '3-5 Years'
        WHEN YearsInCurrentRole BETWEEN 6 AND 10 THEN '6-10 Years'
        WHEN YearsInCurrentRole BETWEEN 11 AND 20 THEN '11-20 Years'
        ELSE 'Above 20 Years'
    END AS role_experience,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY role_experience
ORDER BY MIN(YearsInCurrentRole);

SELECT
    CASE
        WHEN YearsWithCurrManager BETWEEN 0 AND 2 THEN '0-2 Years'
        WHEN YearsWithCurrManager BETWEEN 3 AND 5 THEN '3-5 Years'
        WHEN YearsWithCurrManager BETWEEN 6 AND 10 THEN '6-10 Years'
        WHEN YearsWithCurrManager BETWEEN 11 AND 20 THEN '11-20 Years'
        ELSE 'Above 20 Years'
    END AS manager_experience,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY manager_experience
ORDER BY MIN(YearsWithCurrManager);

SELECT
    JobInvolvement,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY JobInvolvement
ORDER BY JobInvolvement;

SELECT
    Department,
    COUNT(*) AS total_employees,
    ROUND(AVG(MonthlyIncome), 2) AS average_monthly_income,
    MIN(MonthlyIncome) AS minimum_salary,
    MAX(MonthlyIncome) AS maximum_salary,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS attrition_rate
FROM hr_employee_attrition
GROUP BY Department
ORDER BY attrition_rate DESC;

WITH role_attrition AS (
    SELECT
        JobRole,
        COUNT(*) AS total_employees,
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
        ROUND(
            SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
            * 100.0 / COUNT(*),
            2
        ) AS attrition_rate
    FROM hr_employee_attrition
    GROUP BY JobRole
)

SELECT
    JobRole,
    total_employees,
    employees_left,
    attrition_rate,
    RANK() OVER (ORDER BY attrition_rate DESC) AS attrition_rank
FROM role_attrition
ORDER BY attrition_rank;
