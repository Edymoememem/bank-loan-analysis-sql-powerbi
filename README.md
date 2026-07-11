# Bank Loan Analysis Project

## 📌 Project Overview

This project provides a comprehensive, data-driven analysis of a bank's loan lending operations. Using a combination of **SQL** for robust data aggregation and KPI extraction, and **Power BI** for dynamic visual reporting, this project evaluates key lending performance metrics, assesses financial health, and tracks monthly trends to optimize loan portfolio strategies.

The goal is to monitor "Good Loans" vs. "Bad Loans," identify regional and demographic trends, understand the purpose behind borrower requests, and track Month-over-Month (MoM) changes in loan applications, funding, and cash collections.

---

## 📊 Key Insights & Metrics Tracked

### 1. Core Key Performance Indicators (KPIs)

* **Total Loan Applications:** Tracking the overall volume of applications, alongside **Month-to-Date (MTD)** and **Previous Month-to-Date (PMTD)** metrics to measure growth dynamics.
* **Total Funded Amount:** Monitoring the total capital disbursed to borrowers (including MTD and PMTD tracking).
* **Total Amount Received:** Tracking cash inflows and collections from borrowers to evaluate immediate liquidity and recovery.
* **Average Interest Rate & DTI:** Monitoring the average interest rate and Debt-to-Income (DTI) ratio to gauge portfolio risk and borrower financial health.

### 2. Loan Portfolio Quality Analysis

Loans are classified categorically to assess risk performance:

* **Good Loans:** Fully paid or current active loans.
* *Metrics tracked:* Application percentages, total funded amounts, and total received amounts.


* **Bad Loans:** Loans that are past due or in default status.
* *Metrics tracked:* Default rates, total funds at risk, and recovery amounts.



### 3. Granular Breakdowns & Dimensions

The analysis breaks down funding and collections across:

* **Monthly Trends:** Chronological changes in applications and funding.
* **Regional Analysis:** State-by-state assessment of loan volume and metrics.
* **Term Lengths:** Comparing performance between 36-month and 60-month tenures.
* **Employee Tenure:** Segmenting borrower stability based on employment history.
* **Purpose & Home Ownership:** Evaluating risks based on why borrowers take loans (e.g., debt consolidation, small business) and their housing status (mortgage, rent, own).

---

## 🛠️ Tech Stack & Tools Used

* **SQL (MySQL / SQL Server):** Used for database querying, data auditing, processing complex date filters, and validating core calculations (e.g., extracting MTD/PMTD data via `MONTH()` filters).
* **Power BI Desktop:** Used to establish data models, create DAX measures, and design highly interactive dashboard layouts.

---

## 📁 Repository Structure

```text
├── Bank_loan.sql          # SQL Script containing all metric extractions & aggregations
├── syntecxhub4.pbix       # Power BI Dashboard file containing data models and visuals
└── README.md              # Project documentation

```

---

## 💻 SQL Queries & Analysis (`Bank_loan.sql`)

The SQL file contains data processing scripts grouped into logical segments for validation and backend reporting. Examples of queries included:

* **KPI Tracking (e.g., December MTD Applications):**
```sql
SELECT COUNT(id) AS MTD_TOTAL_LOAN_APPLICATIONS
FROM bank_loan_data
WHERE MONTH(issue_date) = 12 AND YEAR(issue_date) = 2021;

```


* **Portfolio Status Breakdown:**
```sql
SELECT loan_status, 
       COUNT(id) AS Total_Loan_Applications,
       SUM(loan_amount) AS Total_Funded_Amount,
       SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data
GROUP BY loan_status;

```


* **Demographic/Purpose Analysis:** Includes queries grouping metrics by `address_state`, `purpose`, and `emp_length` to feed analytical snapshots.

---

## 📉 Power BI Dashboard Design (`syntecxhub4.pbix`)

The interactive dashboard transforms the raw SQL data into clear, actionable executive insights divided into multi-perspective views:

1. **Summary Dashboard:** A high-level executive look at total applications, funding, collections, and overall asset health (Good vs. Bad loan ratio).
2. **Overview Dashboard:** A deep dive into trends utilizing line charts for monthly timelines, bar charts for employee tenure variations, and tree maps for loan purpose allocations.
3. **Details View:** A comprehensive tabular layout providing granular, filterable rows for deep-dive auditing.

   <img width="674" height="403" alt="image" src="https://github.com/user-attachments/assets/05391534-bfe5-4049-bb64-957da91ce288" />


---

## 🚀 How to Run the Project

### Prerequisites

* A SQL Database engine (MySQL Workbench, SQL Server Management Studio, etc.).
* Power BI Desktop installed on your system.

### Steps to Replicate

1. **Database Setup:** Import your raw loan dataset into your SQL database engine.
2. **Run Queries:** Execute the scripts in `Bank_loan.sql` to audit the data and verify key KPI numbers against your source data.
3. **Open Dashboard:** Load the `syntecxhub4.pbix` file using Power BI Desktop.
4. **Connect Data:** Update the data source settings in Power BI to point to your local database or spreadsheet source to see the visuals refresh dynamically.

---

### 👤 Author

* **Edimo Ememem**
* Data Analyst 
* www.linkedin.com/in/edimo-ememem-dataanalyst | edimoiboro@gmail.com
