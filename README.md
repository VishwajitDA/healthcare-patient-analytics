# Healthcare Patient Analytics

End-to-end Data Analytics project analyzing **54,966** cleaned hospital patient records across Python, MySQL, automated PDF reporting, and Power BI.

## Key Findings

| Metric | Value |
| :--- | :--- |
| Raw Records Loaded | 55,500 |
| Cleaned Records Analyzed | 54,966 |
| Average Patient Age | 51.5 years |
| Average Treatment Cost | $25,544.31 |
| Average Hospital Stay | 15.5 days |
| Test Result Split | 33.5% Abnormal, 33.3% Normal, 33.1% Inconclusive |

## Tech Stack
- **Python:** Pandas, NumPy, Matplotlib, Seaborn, FPDF, SQLAlchemy, PyMySQL
- **Database:** MySQL (`healthcare_db.patients`)
- **BI Dashboard:** Power BI Desktop (DAX measures and interactive slicers)

## Repository Contents

| File | Description |
| :--- | :--- |
| `healthcare_analysis.ipynb` | Data cleaning, feature engineering (`Hospital_Stay_Days`, `Age_Group`, `Department`), 10 EDA charts, PDF report builder, and MySQL export |
| `healthcare_dataset.csv` | Raw source dataset (55,500 rows, 15 columns) |
| `cleaned_healthcare_data.csv` | Cleaned dataset exported from Python (54,966 rows, 18 columns) |
| `healthcare_queries.sql` | 10 SQL queries covering totals, gender, age groups, conditions, billing, monthly admissions, departments, stay length, disease ranking, and test results |
| `Healthcare_Project_Report.pdf` | Automated 11-page report containing overview, summary statistics, insights, and all 10 charts |
| `1_age_hist.png` – `10_pairplot.png` | Individual PNG charts saved during EDA |
| `Healthcare_project.pbix` | Interactive Power BI dashboard file (rename here if saved under another name) |

## Visual Highlights
![Patients by Department](6_dept_count.png)
![Patient Test Results Breakdown](7_recovery_pie.png)
![Correlation Heatmap](9_heatmap.png)

## How to Run
1. Run `healthcare_analysis.ipynb` with `healthcare_dataset.csv` in the same folder to regenerate `cleaned_healthcare_data.csv`, the 10 PNG charts, and `Healthcare_Project_Report.pdf`.
2. Create the `healthcare_db` database in MySQL, insert your local password in the final notebook cell, and run `healthcare_queries.sql`.
3. Open the `.pbix` file in Power BI Desktop and refresh the connection to view the interactive dashboard.

## Dashboard Preview

![Healthcare Power BI Dashboard](dashboard_preview.png)

