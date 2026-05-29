CREATE DATABASE hospital_Analysis;

USE hospital_Analysis;

-- Display all records from the hospital_readmission table
SELECT * FROM hospital_readmission;

--------------------------------------------------------
-- TOTAL PATIENT ANALYSIS
--------------------------------------------------------

-- Count total number of patients in the dataset
SELECT COUNT(*) AS total_patient
FROM hospital_readmission;

-- Count total number of readmitted patients
SELECT SUM(label) AS total_readmitted
FROM hospital_readmission;

-- Calculate overall hospital readmission rate percentage
SELECT 
ROUND((SUM(label) / COUNT(*)) * 100, 2)
AS readmission_rate
FROM hospital_readmission;

--------------------------------------------------------
-- PATIENT AGE & HOSPITAL STAY ANALYSIS
--------------------------------------------------------

-- Calculate average age of patients
SELECT AVG(age) AS avg_age
FROM hospital_readmission;

-- Calculate average hospital stay duration
SELECT AVG(length_of_stay) AS AVG_Stay
FROM hospital_readmission;

--------------------------------------------------------
-- GENDER ANALYSIS
--------------------------------------------------------

-- Count total patients by gender
SELECT gender,
COUNT(*) AS total_patients
FROM hospital_readmission
GROUP BY gender;

-- Count total readmitted patients by gender
SELECT gender,
SUM(label) AS total_readmitted
FROM hospital_readmission
GROUP BY gender;

--------------------------------------------------------
-- AGE GROUP ANALYSIS
--------------------------------------------------------

-- Categorize patients into different age groups
-- and calculate total patients & readmissions
SELECT 
CASE
    WHEN age < 30 THEN 'Young'
    WHEN age BETWEEN 30 AND 50 THEN 'Adult'
    WHEN age BETWEEN 51 AND 70 THEN 'Senior'
    ELSE 'Old'
END AS age_group,
COUNT(*) AS total_patients,
SUM(label) AS readmitted
FROM hospital_readmission
GROUP BY age_group;

--------------------------------------------------------
-- DIAGNOSIS ANALYSIS
--------------------------------------------------------

-- Count total cases for each diagnosis
SELECT primary_diagnosis , 
COUNT(*) AS total_cases
FROM hospital_readmission
GROUP BY primary_diagnosis
ORDER BY total_cases DESC;

-- Calculate diagnosis-wise readmission statistics
SELECT primary_diagnosis,
COUNT(*) AS total_patients,
SUM(label) AS readmitted_patients,
ROUND((SUM(label)/COUNT(*))*100,2) AS readmission_rate
FROM hospital_readmission
GROUP BY primary_diagnosis
ORDER BY readmission_rate DESC;

--------------------------------------------------------
-- LENGTH OF STAY ANALYSIS
--------------------------------------------------------

-- Compare average hospital stay based on readmission status
SELECT label,
AVG(length_of_stay) AS avg_stay
FROM hospital_readmission
GROUP BY label;

-- Display patients with hospital stay greater than 10 days
SELECT *
FROM hospital_readmission
WHERE length_of_stay > 10;

--------------------------------------------------------
-- MEDICATION ANALYSIS
--------------------------------------------------------

-- Analyze impact of medication count on readmission rate
SELECT medications_count,
COUNT(*) AS total_patients,
AVG(label)*100 AS readmission_rate
FROM hospital_readmission
GROUP BY medications_count
ORDER BY medications_count;

--------------------------------------------------------
-- INSURANCE ANALYSIS
--------------------------------------------------------

-- Analyze patient readmission based on insurance type
SELECT insurance_type,
COUNT(*) AS total_patients,
SUM(label) AS readmitted,
ROUND(AVG(label)*100,2) AS readmission_rate
FROM hospital_readmission
GROUP BY insurance_type;

--------------------------------------------------------
-- REGION ANALYSIS
--------------------------------------------------------

-- Analyze readmission statistics region-wise
SELECT region,
COUNT(*) AS total_patients,
SUM(label) AS readmitted,
ROUND(AVG(label)*100,2) AS readmission_rate
FROM hospital_readmission
GROUP BY region
ORDER BY readmission_rate DESC;

--------------------------------------------------------
-- SEASONAL ANALYSIS
--------------------------------------------------------

-- Analyze readmission rate across different seasons
SELECT season,
COUNT(*) AS total_patients,
SUM(label) AS readmitted,
ROUND(AVG(label)*100,2) AS readmission_rate
FROM hospital_readmission
GROUP BY season
ORDER BY readmission_rate DESC;

--------------------------------------------------------
-- RISK SCORE ANALYSIS
--------------------------------------------------------

-- Compare average readmission risk score
-- between readmitted and non-readmitted patients
SELECT label,
AVG(readmission_risk_score) AS avg_risk_score
FROM hospital_readmission
GROUP BY label;

--------------------------------------------------------
-- HIGH RISK PATIENT ANALYSIS
--------------------------------------------------------

-- Display top 10 highest risk patients
SELECT patient_id,age,primary_diagnosis,readmission_risk_score
FROM hospital_readmission
ORDER BY readmission_risk_score DESC
LIMIT 10;

--------------------------------------------------------
-- OVERALL HOSPITAL SUMMARY
--------------------------------------------------------

-- Generate overall hospital performance summary
SELECT
COUNT(*) AS total_patients,
SUM(label) AS total_readmitted,
ROUND(AVG(length_of_stay),2) AS avg_stay,
ROUND(AVG(readmission_risk_score),2) AS avg_risk_score
FROM hospital_readmission;

--------------------------------------------------------
-- WINDOW FUNCTION ANALYSIS
--------------------------------------------------------

-- Find top 3 highest-risk patients
-- within each diagnosis category
SELECT *
FROM (SELECT patient_id,primary_diagnosis,readmission_risk_score,RANK() OVER(PARTITION BY primary_diagnosis
ORDER BY readmission_risk_score DESC
) AS ranking
FROM hospital_readmission
) t
WHERE ranking <= 3;