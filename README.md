# Logistics Operations Analysis 2022–2024

An end-to-end data analytics project analyzing logistics operations data: route profitability, fuel costs, driver performance, detention times, and maintenance expenses.

## Tools & Stack

- **Python** (Pandas, SQLAlchemy) — data cleaning and analysis
- **MySQL** — relational database (logistic schema)
- **Jupyter Notebook** — exploratory data analysis and reporting
- **Tableau Public** — interactive dashboard

## Key Questions

| # | Question |
|---|---|
| Q1 | Which routes generate the highest net profit? |
| Q2 | What percentage of revenue is spent on fuel per route? |
| Q3 | Which drivers have the best on-time delivery rate? |
| Q4 | Which cities and facilities have the highest detention times? |
| Q5 | How do safety incidents correlate with driver experience? |
| Q6 | What is the maintenance cost per 1,000 miles by truck? |
| Q7 | How much revenue is lost due to truck downtime? |
| Q8 | How have diesel prices changed over 2022–2024? |

## Key Findings

- **Philadelphia → Seattle** is the most profitable route with **$7.4M** net revenue
- **10 routes** are unprofitable — fuel costs exceed 100% of revenue
- Estimated **$6.7M** in revenue lost due to truck downtime
- Diesel prices dropped from **$4.20** (2022) to **$3.65** (2024), reducing operating costs

## Dashboard

[Logistics Operations Analysis 2022–2024 — Tableau Public](https://public.tableau.com/app/profile/lesia.maz/viz/Logisticproject/LogisticsOperationsAnalysis20222024)

![Dashboard Preview](outputs/dashboard_preview.png)

## Project Structure

```
Final project/
├── Logistics_Operations.ipynb   # main analysis notebook
├── sql/                         # SQL queries for each question
│   ├── q1_top_routes_revenue.sql
│   ├── q2_fuel_cost_ratio.sql
│   ├── q3_drivers_ontime_rate.sql
│   ├── q4_detention_by_facility.sql
│   ├── q6_maintenance_cost.sql
│   └── q7_downtime_lost_revenue.sql
├── data/
│   └── processed/               # exported Excel files for Tableau
└── outputs/                     # saved charts
```

## How to Run

1. Set up a local MySQL database with the `logistic` schema
2. Update the connection string in the notebook (cell 1)
3. Run all cells in `Logistics_Operations.ipynb`
