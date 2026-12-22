CREATE DATABASE IF NOT EXISTS healthcare_db;
USE healthcare_db;

-- 1. Count total patients
SELECT COUNT(*) AS Total_Patients FROM patients;

-- 2. Find patients by gender
SELECT Gender, COUNT(*) AS Patient_Count FROM patients GROUP BY Gender;

-- 3. Analyze age groups
SELECT Age_Group, COUNT(*) AS Patient_Count FROM patients GROUP BY Age_Group ORDER BY Patient_Count DESC;

-- 4. Find common diseases
SELECT Medical_Condition, COUNT(*) AS Cases FROM patients GROUP BY Medical_Condition ORDER BY Cases DESC;

-- 5. Calculate treatment cost (Total & Average by disease)
SELECT Medical_Condition, ROUND(SUM(Billing_Amount), 2) AS Total_Cost, ROUND(AVG(Billing_Amount), 2) AS Avg_Cost 
FROM patients GROUP BY Medical_Condition ORDER BY Total_Cost DESC;

-- 6. Monthly admissions
SELECT DATE_FORMAT(Date_of_Admission, '%Y-%m') AS Admission_Month, COUNT(*) AS Admissions 
FROM patients GROUP BY Admission_Month ORDER BY Admission_Month;

-- 7. Department-wise patients
SELECT Department, COUNT(*) AS Patient_Count FROM patients GROUP BY Department ORDER BY Patient_Count DESC;

-- 8. Average hospital stay
SELECT ROUND(AVG(Hospital_Stay_Days), 1) AS Avg_Stay_Days FROM patients;

-- 9. Rank diseases
SELECT Medical_Condition, COUNT(*) AS Total_Cases,
DENSE_RANK() OVER (ORDER BY COUNT(*) DESC) AS Disease_Rank
FROM patients GROUP BY Medical_Condition;

-- 10. Recovery rate analysis
SELECT Test_Results, COUNT(*) AS Count,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM patients), 2) AS Percentage
FROM patients GROUP BY Test_Results;
