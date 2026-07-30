-- QUERY 1: See what the data looks like
SELECT * FROM patients LIMIT 5;

-- QUERY 2: How many null/missing values per column?
SELECT 
  'Patient_ID' AS column_name, 
  COUNT(*) - COUNT(Patient_ID) AS null_count
FROM patients
UNION ALL
SELECT 'Age', COUNT(*) - COUNT(Age) FROM patients
UNION ALL
SELECT 'Gender', COUNT(*) - COUNT(Gender) FROM patients
UNION ALL
SELECT 'Condition', COUNT(*) - COUNT(Condition) FROM patients
UNION ALL
SELECT 'Length_of_Stay', COUNT(*) - COUNT(Length_of_Stay) FROM patients;

-- QUERY 3: Find duplicate patient IDs
SELECT Patient_ID, COUNT(*) AS how_many_times
FROM patients
GROUP BY Patient_ID
HAVING COUNT(*) > 1;

-- QUERY 4: Average length of stay
SELECT 
  ROUND(AVG(Length_of_Stay), 2) AS avg_stay_days,
  MIN(Length_of_Stay) AS min_days,
  MAX(Length_of_Stay) AS max_days,
  COUNT(*) AS total_patients
FROM patients;

-- QUERY 5: Readmission rate
SELECT 
  Readmission,
  COUNT(*) AS count,
  ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER(), 1) AS percentage
FROM patients
GROUP BY Readmission;

-- QUERY 6: Top 10 conditions
SELECT 
  Condition,
  COUNT(*) AS admission_count
FROM patients
GROUP BY Condition
ORDER BY admission_count DESC
LIMIT 10;

-- QUERY 7: Average cost by outcome
SELECT 
  Outcome,
  ROUND(AVG(Cost), 2) AS avg_cost,
  COUNT(*) AS patient_count
FROM patients
GROUP BY Outcome;

-- QUERY 8: Average satisfaction by condition
SELECT 
  Condition,
  ROUND(AVG(Satisfaction), 2) AS avg_satisfaction,
  COUNT(*) AS patient_count
FROM patients
GROUP BY Condition
ORDER BY avg_satisfaction DESC;
