-- Question 1 What is the average BMI for diabetic and non-diabetic patients?
SELECT
    CASE WHEN Outcome = 1 THEN 'Diabetic' ELSE 'Non-Diabetic' END AS Diagnosis,
    AVG(BMI) AS Average_BMI
FROM
    cleaned_data
GROUP BY
    Outcome;
--Question 2.How many patients in each age group (e.g., 20-29, 30-39, etc.) have diabetes?
SELECT FLOOR(Age/10)*10 AS Age_Group,
COUNT(*) AS patient_count
FROM cleaned_data
WHERE Outcome = 1
GROUP BY Age_Group
ORDER BY Age_Group;
--Question 3.What is the distribution of blood pressure values for those with and without diabetes?
SELECT Outcome,BloodPressure,count(*)AS count_bp
FROM cleaned_data
GROUP BY Outcome,BloodPressure
ORDER BY Outcome,BloodPressure;
--Question 4.What age range has the highest prevalence of diabetes?
SELECT floor(Age/10)*10 AS Age_Group,
count (*) AS diabetes_cases
FROM cleaned_data
WHERE Outcome=1
GROUP BY Age_Group
ORDER BY diabetes_cases DESC LIMIT 1;
--Question 5.What proportion of patients have both high BMI (>30) and high blood pressure (>85)?
SELECT 100.0*sum(CASE WHEN BMI > 30 AND BloodPressure > 85 THEN 1 ELSE 0 END)/count(*) AS proportion_pct
FROM cleaned_data;
--Question 6.What is the minimum, maximum, and average age of diabetic patients?
SELECT
    MIN(Age) AS Min_Diabetic_Age,
    MAX(Age) AS Max_Diabetic_Age,
    AVG(Age) AS Average_Diabetic_Age
FROM
    cleaned_data
WHERE
    Outcome = 1;
--Question 7. How does average BMI differ across different age groups for both diabetic and non-diabetic patients?
SELECT
CAST(Age / 10 AS INT) * 10 || '-' || (CAST(Age / 10 AS INT) * 10 + 9) AS Age_Group,
CASE WHEN Outcome = 1 THEN 'Diabetic' ELSE 'Non-Diabetic' END AS Diagnosis,
    
    AVG(BMI) AS Average_BMI
FROM
    cleaned_data
GROUP BY
    Age_Group, Diagnosis
ORDER BY
    Age_Group, Diagnosis;
-- Question 8.What percentage of patients with BMI above 35 have diabetes?
SELECT 100.0*sum(CASE WHEN BMI > 35 AND Outcome = 1 THEN 1 ELSE 0 END)/count(*) AS percent_high_bmi_diabetes
FROM cleaned_data;
--Question 9.Are there age groups where most patients with normal blood pressure (<80) do not have diabetes?
SELECT FLOOR (Age/10)*10 AS Age_Group,
sum(CASE WHEN Outcome =0 THEN 1 ELSE 0 END)AS non_diabetic_count,
sum(CASE WHEN Outcome = 1 THEN 1 ELSE 0 END) AS diabetic_count
FROM cleaned_data
WHERE BloodPressure <80
GROUP BY Age_Group
HAVING(CASE WHEN Outcome =0 THEN 1 ELSE 0 END)> (CASE WHEN Outcome = 1 THEN 1 ELSE 0 END);
--Question 10.Which combination of age and BMI group has the highest count of diabetic patients?
SELECT floor(Age/10)*10 As Age_Group,
Floor(BMI/5)*5 AS BMI_Group,
count (*) AS diabetic_count
FROM cleaned_data
WHERE Outcome = 1
GROUP BY Age_Group, BMI_Group
ORDER BY diabetic_count DESC LIMIT 1;
