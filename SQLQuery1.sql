--Adding id Primary Key
ALTER TABLE dbo.insurance
ADD id INT IDENTITY(1,1) PRIMARY KEY;

--Task 1
--1.1 Retrieve records where BMI is between 25 and 30 (inclusive).
SELECT *FROM dbo.insurance
WHERE bmi BETWEEN 25 AND 30;

/*1.2 Insert a new record for an insured individual with the following details:
Age: 35, Sex: Female, BMI: 28, Children: 1, Smoker: No, Region: Southeast, Charges: 5,000*/

INSERT INTO dbo.insurance (age, sex, bmi, children, smoker, region, charges)
VALUES (35, 'female', 28, 1, 'no', 'southeast', 5000);

--1.3 Delete records of insured individuals from the Southwest region who are non-smokers
DELETE FROM dbo.insurance
WHERE region = 'southwest' AND smoker = 'no';

--Task 2
--2.1 Calculate the average charges for insured individuals based on their smoking status.
SELECT smoker, AVG(charges) AS avg_charges
FROM dbo.insurance
GROUP BY smoker;

--2.2Create a new table named high_bmi_insured containing records of individuals with a BMI greater than 30
IF OBJECT_ID('dbo.high_bmi_insured','U') IS NOT NULL DROP TABLE dbo.high_bmi_insured;

SELECT *INTO dbo.high_bmi_insured
FROM dbo.insurance
WHERE bmi > 30;

--2.3Rename table high_bmi_insured to claims
EXEC sp_rename 'dbo.high_bmi_insured', 'claims';

--2.4 Perform a right join to display records from the claims table and matched records from the insurance table
SELECT * FROM claims
RIGHT JOIN dbo.insurance ON claims.id = dbo.insurance.id

-- Task 3
--3.1 Identify the proportion of smokers vs non-smokers within each region
SELECT region, smoker, COUNT(*) AS people_count
FROM dbo.insurance
GROUP BY region, smoker

--3.2 Display the distribution of BMI values using histogram-like queries for specified ranges
SELECT 
  CASE 
    WHEN bmi < 18.5 THEN 'Underweight (<18.5)'
    WHEN bmi BETWEEN 18.5 AND 24.9 THEN 'Normal (18.5–24.9)'
    WHEN bmi BETWEEN 25 AND 29.9 THEN 'Overweight (25–29.9)'
    ELSE 'Obese (>=30)'
  END AS bmi_category,
  COUNT(*) AS people_count
FROM dbo.insurance
GROUP BY 
  CASE 
    WHEN bmi < 18.5 THEN 'Underweight (<18.5)'
    WHEN bmi BETWEEN 18.5 AND 24.9 THEN 'Normal (18.5–24.9)'
    WHEN bmi BETWEEN 25 AND 29.9 THEN 'Overweight (25–29.9)'
    ELSE 'Obese (>=30)'
  END
ORDER BY MIN(bmi);


--Task 4
--4.1Calculate the total charges and average BMI for each region.
SELECT region, SUM(charges) AS total_charges, AVG(bmi) AS avg_bmi
FROM insurance
GROUP BY region;
--4.2 2.	Extract a refined subset of data where insured individuals have a BMI above 30, are smokers, and have more than 2 children
SELECT *FROM insurance
WHERE bmi > 30 AND smoker = 'yes' AND children > 2;