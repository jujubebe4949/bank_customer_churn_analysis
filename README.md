# Bank Customer Churn Analysis

**Which bank customers are most likely to leave, and where should a retention team focus first?**

An end-to-end analysis of 10,000 bank customers using **SQL, Python and Power BI**: data quality checks, segment analysis, statistical testing, a simple predictive model and an interactive dashboard.

![Power BI dashboard](dashboard.png)

---

## Key findings

| # | Finding | Evidence |
|---|---------|----------|
| 1 | **Inactive customers aged 40–59 are the highest-risk group** | 18% of customers but **41% of all churners**. Their churn rate is 47%, against 15% for everyone else |
| 2 | **Inactivity hits older customers hardest** | Inactive customers aged 50–59 churn at 81% (vs 37% when active), and aged 60+ at 86% (vs 13%) |
| 3 | **3–4 products signals risk, not loyalty** | 280 of 326 customers with 3 or more products left (83–100% churn) |
| 4 | **Two products is the sweet spot** | 7.6% churn with two products vs 27.7% with one |
| 5 | **Region is not a meaningful driver** | Churn ranges from 18.6% to 22.6% across cities, but the difference is not statistically significant (chi-square p ≈ 0.26) |

![Churn by age group and activity](churn_by_age_activity.png)

## Recommendations

1. **Prioritise re-engagement for inactive customers aged 40–59.** Cutting churn in this group by 10 percentage points would keep about 177 customers and lower overall churn from 20.4% to 18.6%.
2. **Review how customers end up with 3+ products.** Near-total churn suggests products are being cross-sold that customers do not value.
3. **Encourage a well-matched second product for single-product customers**, the group with the most room to improve.
4. **Avoid region-based retention campaigns.** The data shows no real regional effect.

---

## Approach

1. **Data quality checks (SQL and Python):** confirmed no missing values, duplicate IDs, invalid codes or out-of-range ages.
2. **Segment analysis:** churn rate by age group, activity, number of products and gender, including age × activity combinations.
3. **Statistical testing:** chi-square tests to separate real differences from noise. Age, activity, product count and gender are significant, while region and credit-card ownership are not.
4. **Model check:** a logistic regression (test ROC AUC 0.82) confirms age, inactivity and holding more than two products as the strongest drivers when all factors are considered together.
5. **Dashboard (Power BI):** interactive filters by region, age group and product count, with DAX measures for churn KPIs.

## Repository contents

| File | Description |
|------|-------------|
| `churn_analysis.ipynb` | Python notebook: data checks, segment analysis, chi-square tests, logistic regression |
| `churn_analysis.sql` | SQL queries for data checks and segment churn rates |
| `Bank Customer Churn Analysis Dashboard.pbix` | Power BI dashboard |
| `churn_data.csv` | Dataset used in the analysis |
| `dashboard.png`, `churn_by_age_activity.png` | Dashboard screenshot and chart |

## Tools

SQL (SQLite) · Python (pandas, SciPy, scikit-learn, Matplotlib) · Power BI (DAX)

## Dataset

Public bank customer churn dataset from [Kaggle](https://www.kaggle.com/datasets/smmmmmmmmmmmm/customer-churn-analysis-of-kiwibank) (10,000 customers, regions labelled with New Zealand cities). This is a teaching dataset and does not represent real customers of any bank.
