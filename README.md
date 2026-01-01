# 📊 US Superstore Sales Analysis (SQL Project)

## 🎯 Project Overview
This project performs a deep-dive analysis of the **US Superstore dataset** using SQL. The goal is to transform raw sales data into actionable business insights by examining profitability, identifying loss-making areas, and highlighting top-performing customers.

## 🚀 Key Analysis Phases
The project is divided into five comprehensive phases:
1. **Data Cleaning:** Identifying null values, correcting data types, and ensuring data integrity.
2. **Profitability Analysis:** Categorizing orders into profit segments (High Profit, Critical Loss, etc.).
3. **Loss Analysis:** Detailed investigation into the **Furniture category**, which contributed to significant losses (approx. -$44k).
4. **VIP Customer Analysis:** Identifying the top 10 customers by net profit to prioritize loyalty programs.
5. **Business Recommendations:** Strategic insights to improve profit margins and regional performance.

## 📁 Project Structure
* `superstore_analysis_script.sql`: The main SQL script containing all analysis phases.
* `data_outputs/`: Directory containing exported results in CSV format:
    * `Data_Cleaning_Results.csv`
    * `Profit_Categorization_Summary.csv`
    * `Category_Loss_Analysis.csv`
    * `Top_10_VIP_Customers.csv`

## 💡 Key Findings
* **Most Profitable Region:** The **West** region maintains the healthiest margins with lower average discounts.
* **Critical Issue:** High discounts (up to 24%) in the **Central** region are eroding profits.
* **Top Customer:** Tamara Chand is the leading customer by profit contribution.

## 🛠️ Tools Used
* **Database:** SQLite / PostgreSQL
* **Tool:** DBeaver SQL Client
