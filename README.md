# UPI Transaction Analysis - Capstone Project

**Prepared by:** Rishiraj Roy  
**Primary Email:** rishirajroy3110@gmail.com  
**APAAR ID:** 147954801797  
**Location:** Newtown Alipurduar, West Bengal, India  
**Program:** IBM Certified Data Analytics with Gen AI (Adda247 / Career247)  

---

## Project Overview
This capstone project delivers an end-to-end data analytics and business intelligence solution for a leading Unified Payments Interface (UPI) digital payments platform. The project addresses key operational challenges including fraud risk mitigation, transaction failure bottlenecks, merchant performance, and user behavior segmentation across millions of records.

---

## Recommended Examiner Evaluation Roadmap
To evaluate this project comprehensively, please review the submitted files in the following structured sequence:

### 1. Data Validation & Quality Log (Excel)
* **File to Check:** Excel data validation worksheet / Data Quality Log.
* **What to Look For:** 
  * Foreign key relationship verifications across customer master, device info, UPI accounts, transaction history, and feedback surveys.
  * Conditional formatting highlighting missing values, blank fields in critical columns (`amount`, `status`, `fraud_flag`), and inconsistent categorical entries.
  * Standardized categorical values and date formatting across tables.

### 2. Database Design & SQL Extraction (SQL Server / T-SQL)
* **File to Check:** `sql_queries_report.pdf` (or raw DDL scripts and SQL query logs).
* **What to Look For:**
  * **Database DDL:** Table creation scripts for `customer_master`, `device_info`, `upi_account_details`, `merchant_info`, `upi_transaction_history`, `customer_feedback_surveys`, and `fraud_alert_history` with proper primary keys, foreign keys, and constraints.
  * **Analytical Queries:** SQL queries extracting platform health metrics, top performing merchants, regional fraud rates, customer feedback vs. transaction failures, and window functions (`ROW_NUMBER() OVER(PARTITION BY...)`) isolating top customer transactions.

### 3. Data Wrangling, EDA & Statistical Testing (Python / Jupyter Notebook)
* **File to Check:** `Phase 4 - upi_transaction_data_analysis (2).html` (Jupyter Notebook export).
* **What to Look For:**
  * **Python-SQL Pipeline:** Secure connection strings using `sqlalchemy` and `pyodbc` pulling data into Pandas dataframes.
  * **Feature Engineering:** Derived columns including `Avg_Txn_Value_Per_Customer`, `Failure_Rate_Percent`, and `Fraud_Ratio_Percent`.
  * **Inferential Statistics (SciPy & Statsmodels):**
    * *Chi-Square Test:* Evaluated association between fraud flags and payment channels ($p = 0.143$).
    * *Independent T-Test:* Compared spending habits between Android and iOS users ($p = 0.588$).
    * *Pearson Correlation:* Analyzed relationship between customer risk scores and transaction amounts ($r = 0.0034, p = 0.775$).
    * *ANOVA:* Evaluated regional fraud rate variances ($p = 0.822$).

### 4. Interactive Dashboards (Power BI)
* **File to Check:** `Phase 5 - upi_transaction_data_analysis_Power_BI_dashboard.pbix` (and associated dashboard screenshots).
* **What to Look For:**
  * **Executive Dashboard:** Total Transactions (100K), Total Value (₹4.24M), Fraud Rate (2.00%), Failure Rate (5.87%), year-over-year growth trend, channel donut chart, and regional failure rate bar charts with interactive region/device/status slicers.
  * **Fraud Analyst Dashboard:** Drill-down views of fraud alerts by type (`unusual_time`, `frequent_failure`, `suspicious_login`, `unusual_amount`) and device type distribution (Android, iOS, Tablet, Feature Phone).

### 5. Final Executive Report & Strategic Recommendations (Step 9)
* **File to Check:** `Phase 6 - Strategic Insights & Recommendations - UPI Transaction Analytics - Final Executive Report.pdf`.
* **What to Look For:**
  * Top 5 data-driven insights synthesising SQL, Python statistical tests, and Power BI dashboard observations.
  * 3 prioritized strategic recommendations backed by quantitative metrics and estimated business impact (e.g., universal security deployment over geo-fencing, stricter P2P/merchant onboarding KYC checks).

---
*Thank you for reviewing the UPI Transaction Analytics Capstone Project!*
