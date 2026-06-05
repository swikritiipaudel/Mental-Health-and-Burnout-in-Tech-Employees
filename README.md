# Mental-Health-and-Burnout-in-Tech-Employees
Full pipeline analysis of mental health burnout in tech employees using Python, SQL, and Power BI

---

## Tools Used

| Tool | Purpose |
|---|---|
| Python (Pandas, NumPy) | Data cleaning & feature engineering |
| Matplotlib | Exploratory visualizations |
| PostgreSQL | Data storage & advanced SQL analysis |
| Power BI & DAX | Interactive dashboard & KPI metrics |

---

## Dataset Overview

- 1,400+ tech employee records
- Columns include: job role, industry, country, burnout score, stress 
  score, sleep hours, salary, therapy access, work hours, and more
- Data required significant cleaning — inconsistent gender labels, 
  dirty country names, outliers, and missing values

---

## Python — Cleaning & EDA

**Key cleaning steps:**
- Standardized inconsistent gender labels (M, Man, Male → Male)
- Fixed dirty country names (U.S.A, US, United States → USA)
- Removed outliers in age, salary, work hours, and sleep hours
- Fixed logical inconsistencies (e.g. uses_therapy =1 but therapy_access =0)
- Filled missing values using median and mode strategies

**Feature engineering:**
- `burnout_level` — categorized burnout score into Low / Medium / High / Severe
- `overworked` — flagged employees working more than 45 hours/week
- `sleep_deprived` — flagged employees sleeping less than 6 hours/night

**Matplotlib Dashboard:**
![Dashboard](Dashboard.png)

---

## SQL — Advanced Analysis

Connected cleaned data to PostgreSQL and ran 5 targeted queries:

**1. Does Therapy Actually Reduce Burnout?**
Compared average burnout score, stress score, and job satisfaction 
between employees who use therapy vs those who don't.

**2. High Risk Employees**
Identified employees with burnout ≥ 7, no therapy access, job change 
intention, and working 50+ hours — the most vulnerable group.

**3. Countries by Burnout**
Ranked all countries by average burnout score alongside average salary 
using window functions.

**4. Top 3 Most Burned Out Employees Per Job Role**
Used ROW_NUMBER() with PARTITION BY to find the most burned out 
individuals in each job role.

**5. Gender Pay Gap by Seniority**
Compared average salaries between Male and Female employees across 
all seniority levels.

---

## Power BI Dashboard

### Overview — KPIs & High Burnout by Role
![Chart I](Chart%20I.png)

Key metrics: 88 High performer at risk of leaving job
21.37% therapy gap,
25.36% sleep deprivation risk, 
22.51% retention risk, 
avg burnout score of 5.71

### Burnout & Stress by Industry and Seniority
![Chart II](Chart%20II.png)

- Mid-level employees account for 21.35% of high burnout cases
- Higher salary does not always mean lower stress
- Wellness Score across the dataset: 5.37 / 10

### Therapy, Retention Risk & Job Satisfaction
![Chart III](Chart%20III.png)

- Gaming and AI/ML Startup industries have the highest therapy usage
- Job satisfaction drops significantly in smaller companies
- Singapore and India show the highest retention risk

---

## Key Findings

- **Software Engineers** are the most burned out job role in the dataset
- **More work hours = higher burnout** — a clear positive trend confirmed 
- **Employees with therapy access** show lower burnout and higher job 
  satisfaction scores
- **Sleep deprivation spikes** when deadline pressure exceeds 8/10
- **USA pays the highest** average salary ($113K) but stress levels 
  remain high across all countries
- **Small companies** have the lowest average job satisfaction scores

---

## Files in this Repo

| File | Description |
|---|---|
| `mental_health_project.ipynb` | Full Python cleaning & EDA notebook |
| `Mental_health.sql` | 5 SQL queries for advanced analysis |
| `mental_health_dashboard.png` | Matplotlib 6-chart dashboard |
| `mental_health_dirty.csv` | Raw dataset |

---

## About

Made by [Swikriti Paudel](https://github.com/swikritiipaudel)
