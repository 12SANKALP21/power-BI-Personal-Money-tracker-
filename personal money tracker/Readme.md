# 💰 Personal Money Tracker Dashboard

A personal finance dashboard built using **Excel, Python, PostgreSQL, and Power BI**.

---

## 📌 Project Overview

This project automates the process of updating personal financial data from Excel to an interactive Power BI dashboard.

Instead of manually importing data into Power BI every time, Python automates the data preparation and SQL update process.

---

## 🛠 Tools Used

### 📊 Microsoft Excel
Excel is the primary data source where all financial transactions are maintained.

It contains:
- Income
- Expenses
- Savings
- Investments
- College Expenses

---

### 🐍 Python

Python acts as the automation layer.

It is used to:

- Read the original Excel workbook.
- Update the required CSV files from Excel sheets.
- Execute an update script that transfers the latest CSV data into PostgreSQL.

This removes the need to manually update the database after editing Excel.

---

### 🐘 PostgreSQL

PostgreSQL stores the latest financial data.

Python updates the SQL tables automatically, and Power BI imports data directly from these tables.

No SQL Views or Stored Procedures were used in this project.

### 📈 Power BI
Power BI imports data from PostgreSQL and is responsible for:

- Data Modeling
- Relationships
- Calendar Table
- DAX Measures
- KPI Cards
- Interactive Charts
- Financial Dashboard

The dashboard provides insights into:
- Income
- Expenses
- Savings
- Investments
- College Expenses
- Monthly Analysis
---
# 🔄 Project Workflow

```
Excel Workbook
      │
      ▼
Python
(Update CSV Files)
      │
      ▼
Python SQL Update Script
      │
      ▼
PostgreSQL Database
      │
      ▼
Power BI Dashboard
```
## 🖥 Desktop Control Panel (Python GUI)

To simplify the workflow, a custom desktop application was developed using Python (Tkinter) and converted into a standalone **Windows executable (.exe)**.

The Control Panel allows the entire data pipeline to be managed from a single interface without opening Python or running scripts manually.

### Features

- 📄 **Open Excel File**
  - Opens the main `Money_Tracker.xlsx` workbook for entering new financial transactions.

- 🔄 **Update CSV**
  - Runs the Python script that converts the latest Excel sheets into updated CSV files.

- 🗄 **Update SQL Database**
  - Executes the Python script that imports the updated CSV data into PostgreSQL.

- 📊 **Open Power BI Dashboard**
  - Launches the Power BI dashboard directly.

- ⚡ **Refresh All**
  - Executes the complete update pipeline:
    1. Update CSV files
    2. Update PostgreSQL database
    3. Open Power BI Dashboard

This automation significantly reduces manual work and makes the entire reporting process faster and more user-friendly.

## 🚀 Skills Demonstrated

- Microsoft Excel
- Python Automation
- PostgreSQL
- Power BI
- DAX
- Data Modeling
- Dashboard Design
- Data Visualization
- python GUI
- exe files generation

---

## 👨‍💻 Author

**Sankalp Singh**

Aspiring Data Analyst | MIS Executive
