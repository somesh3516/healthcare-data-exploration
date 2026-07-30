# Healthcare Data Quality & Exploration

## Overview
Analyzed hospital patient records to assess data quality, understand patient demographics, and identify key operational insights.

## Dataset
- **Source:** Kaggle Hospital Patient Records
- **Records:** Total records: 984
- **Columns:** 'Patient_ID', 'Age', 'Gender', 'Condition', 'Procedure', 'Cost', 'Length_of_Stay', 'Readmission', 'Outcome', 'Satisfaction'

## Key Findings

### Data Quality
- 0 duplicate patient records found
- No duplicate patient IDs found.

### Patient Demographics
- Average patient age: 53.8 years
- Age range: 25 - 78 years
- Gender distribution: 
Female    524
Male      460

### Hospital Operations
- Average length of stay: 37.7 days
- Readmission rate: 26.8%

### Financial Impact
- Average cost per admission: $8367.48

### Top Admission Conditions
1. Fractured Leg   (67 admissions)
2. Heart Attack    (67 admissions)
3. Fractured Arm   (66 admissions)
## Files in This Project
- `analysis.ipynb` — Full exploratory analysis with visualizations and Python code
- `queries.sql` — SQL queries for data validation and aggregation
- `hospital.csv` — Original dataset
- `README.md` — This file

## Tools Used
- **Python:** pandas, matplotlib, seaborn
- **SQL:** Data validation and aggregation queries
- **Environment:** Jupyter Notebook

## How to Run This Project

### Install required tools
```bash
pip install pandas matplotlib seaborn jupyter
```

### Open the notebook
```bash
jupyter notebook
```

### Run the cells
- Click each cell and press **Shift + Enter** to run it
- See the output and charts appear below each cell

## Key Insights
Extended Hospital Stays for Serious Conditions:
Average length of stay is 37.7 days, significantly longer than the healthcare industry baseline (typically 5-7 days). This suggests the dataset includes complex, high-acuity cases requiring prolonged treatment (cancer, stroke, heart attack).


High-Cost Conditions Drive Healthcare Spending
Costs range from $100 to $25,000, with an average of $8,367 per admission. Cancer surgeries and heart procedures account for the highest expenses ($25,000), while minor injuries (allergic reactions) are minimal costs ($100). Identifying these cost drivers is critical for hospital budget planning.

Readmission Rate Below National Average:
At 26.8% readmission rate, this facility is performing well. However, patients with "Recovered" outcomes have slightly higher readmission (27.6%) than "Stable" patients (25.7%), suggesting some recovered patients may need stronger post-discharge follow-up.

Patient Satisfaction Tied to Outcomes:
Patients who fully recovered rate satisfaction at 3.84/5.0, while those in stable condition rate 3.24/5.0. This 0.6-point gap suggests that symptom resolution and complete recovery are key drivers of patient satisfaction — outcomes matter more than other factors.

Balanced Case Mix Across Conditions:
No single condition dominates the patient population. Top conditions (Fractured Leg, Heart Attack, Stroke) each represent only 6-7% of admissions. This diversity indicates the hospital handles a wide range of clinical cases, which is valuable for operational planning and staff training.

Data Quality Is Excellent:
0 duplicate patient records and 0 missing values across all columns. The clean dataset means analysis results are reliable and no data cleaning was needed which is unusual for real-world healthcare data.
