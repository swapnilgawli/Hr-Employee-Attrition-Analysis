create database hr_employee_attrition;
USE hr_employee_attrition;
SELECT * FROM `hr employee attrition analysis` LIMIT 10;
 SELECT count(*) FROM `hr employee attrition analysis`;
ALTER TABLE `hr employee attrition analysis`
CHANGE COLUMN `ï»¿Age` Age INT;
SELECT
	SUM(CASE WHEN Age IS NULL THEN 1 END) AS Age_Null,
    SUM(CASE WHEN Attrition IS NULL THEN 1 END) AS Attrition_Null,
    SUM(CASE WHEN BusinessTravel IS NULL THEN 1 END) AS BusinessTravel_Null,
    SUM(CASE WHEN DailyRate IS NULL THEN 1 END) AS DailyRate_Null,
    SUM(CASE WHEN Department IS NULL THEN 1 END) AS Department_Null,
    SUM(CASE WHEN MonthlyIncome IS NULL THEN 1 END) AS MonthlyIncome_Null
FROM `hr employee attrition analysis`; 
SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT EmployeeNumber) AS unique_rows
FROM `hr employee attrition analysis`;
SELECT 
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 END) AS Employees_Left,
    COUNT(*) AS Total_Employees,
    ROUND(
        (SUM(CASE WHEN Attrition = 'Yes' THEN 1 END) / COUNT(*)) * 100,
        2
    ) AS Attrition_Rate
FROM `hr employee attrition analysis`;
SELECT 
    Department,
    COUNT(*) AS Employees_Left
FROM `hr employee attrition analysis`
WHERE Attrition = 'Yes'
GROUP BY Department
ORDER BY Employees_Left DESC;
SELECT
	JobRole,
    COUNT(*) AS Employees_Left
FROM `hr employee attrition analysis`
WHERE Attrition = 'Yes'
GROUP BY JobRole
ORDER BY Employees_Left DESC;
SELECT 
    Gender,
    COUNT(*) AS Employees_Left
FROM `hr employee attrition analysis`
WHERE Attrition = 'Yes'
GROUP BY Gender;
SELECT 
    CASE
        WHEN MonthlyIncome < 3000 THEN 'Low Income'
        WHEN MonthlyIncome BETWEEN 3000 AND 6000 THEN 'Medium Income'
        ELSE 'High Income'
    END AS IncomeBand,
    COUNT(*) AS Employees_Left
FROM `hr employee attrition analysis`
WHERE Attrition = 'Yes'
GROUP BY IncomeBand;

