# Customer Retention Cohort Analysis

## About the Project
I built this project to understand how customer retention works using real data and real tools used in companies. The main idea is to track how customers return over time based on the month they first purchased.

This project helped me learn how SQL, Python automation, and Power BI dashboards work together in a real analytics workflow.

---

## Problem Statement
Businesses want to know:
- How many customers come back after their first purchase
- How retention changes month by month
- Which customer groups drop off early

Cohort analysis is a simple and effective way to answer these questions.

---

## Tools Used
- **PostgreSQL** – to store data and create cohort views using SQL  
- **Python (Pandas, psycopg2)** – to fetch data and automate reports  
- **Power BI** – to visualize retention using a cohort heatmap  
- **Windows Task Scheduler** – to run the Python script automatically  
- **GitHub** – to manage and share the project  

---

## How Cohort Analysis Works Here
- Customers are grouped based on their **first purchase month**
- Each month after that is tracked using a **cohort index** (Month 0, Month 1, Month 2, etc.)
- Retention percentage is calculated in Power BI using DAX
- The final output is a cohort retention matrix that shows customer behavior over time

---

## Automation
- A Python script connects to PostgreSQL using environment variables
- It reads data from SQL views
- Generates an updated Excel report
- Logging is added to track script execution
- The script can be scheduled to run daily

---

## Dashboard
- Built using Power BI
- Shows retention percentages in a cohort matrix
- Conditional formatting is used to highlight drop-offs
- No misleading totals are shown to keep the analysis clean

---

## Project Structure

Customer-Retention/
│
├── cohort_views.sql
├── daily_cohort_report.py
├── customer_retention.pbix
├── .gitignore
└── README.md




## Security
- Database credentials are not hardcoded
- Environment variables are used for sensitive information
- `.env` file is ignored using `.gitignore`

---

## What I Learned
- Writing SQL for cohort analysis
- Automating reports using Python
- Connecting Power BI to a database
- Handling credentials securely
- End-to-end analytics workflow



                                    Author:
                                      Varshini
