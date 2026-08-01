# 🛒 E-Commerce Sales & Profit Analytics

## 📖 Overview

This project presents an end-to-end **E-Commerce Sales & Profit Analytics** solution built using **Python, SQL, and Power BI**. The objective was to transform raw retail transaction data into actionable business insights by performing data cleaning, exploratory data analysis (EDA), SQL-based business analysis, and interactive dashboard development.

The project analyzes **9,994 retail transactions** across **2014–2017** to identify sales trends, profitability, customer behavior, product performance, regional performance, and the impact of discounts on business profitability.

---

## 🎯 Business Problem

E-commerce companies generate thousands of transactions every year. While the raw data contains valuable information, it is difficult for business teams to quickly answer questions such as:

- Which product categories generate the highest revenue?
- Which products are profitable and which generate losses?
- Which regions contribute the highest sales?
- How do discounts affect profit margins?
- Which customer segment contributes the most revenue?
- How has sales performance changed over time?

This project provides an interactive dashboard that enables business users to monitor KPIs and make data-driven decisions.

---

# 📊 Dashboard Preview

(Dashboard Preview/Dashboard Image.png)

---

## 📂 Dataset Information

- **Domain:** E-Commerce / Retail
- **Records:** 9,994
- **Period:** 2014 – 2017
- **Source:** Sample Superstore Dataset

### Main Columns

- Order Date
- Ship Date
- Customer Details
- Product Details
- Category
- Sub-Category
- Sales
- Profit
- Quantity
- Discount
- Region
- State

---

# 🛠️ Tech Stack

- Python
- Pandas
- NumPy
- Plotly
- SQL (MySQL)
- Power BI
- DAX
- Git
- GitHub

---

# 🔄 Project Workflow

Raw Dataset
⬇
Data Cleaning
⬇
Feature Engineering
⬇
Exploratory Data Analysis (EDA)
⬇
SQL Business Analysis
⬇
Power BI Dashboard
⬇
Business Insights

---

# 🧹 Data Cleaning & Feature Engineering

The dataset was cleaned and transformed using **Python (Pandas)**.

### Data Cleaning

✔ Checked missing values

✔ Removed duplicate records

✔ Converted date columns into datetime format

✔ Verified data types

✔ Cleaned inconsistent values

### Feature Engineering

Created new analytical columns including:

- Order Year
- Order Month
- Order Month Name
- Quarter
- Year Month
- Order Day Name
- Weekend Order
- Delivery Days
- Delivery Speed
- Profit Margin %

These features enabled detailed time-series and profitability analysis.

---

# 📈 Exploratory Data Analysis (Python)

Performed exploratory data analysis using **Pandas** and **Plotly**.

The analysis included:

- Monthly Sales Trend
- Quarterly Sales Analysis
- Year-over-Year Sales Growth
- Weekday vs Weekend Sales
- Category Performance
- Sub-Category Performance
- Discount Analysis
- Profit Margin Analysis
- Customer Segment Analysis
- Shipping Mode Analysis
- Product Performance
- Regional & State Performance

---

# 🗄️ SQL Business Analysis

Business insights were generated using **MySQL**.

### SQL Concepts Used

- GROUP BY
- Aggregate Functions
- CASE Statements
- Common Table Expressions (CTEs)
- Window Functions
- ROW_NUMBER()
- RANK()
- LAG()

### Business Analysis Performed

- Overall Business KPIs
- Annual Sales Trend
- Year-over-Year Growth Analysis
- Category & Sub-Category Performance
- Product Ranking
- Top & Bottom Performing Products
- Customer Analysis
- Customer Ranking
- Regional Performance
- State-wise Analysis
- Discount Impact Analysis
- Profitability Analysis

---

# 📊 Power BI Dashboard

The interactive dashboard was developed using **Power BI** and **DAX**.

### KPI Cards

- Total Sales
- Total Profit
- Total Orders
- Total Customers
- Total Quantity
- Average Order Value (AOV)
- Profit Margin %

### Dashboard Visualizations

- 📈 Monthly Sales Trend
- 🍩 Sales Contribution by Category
- 📊 Profit by Sub-Category
- 📍 Sales by Region
- 📉 Profit Margin vs Discount
- 🏆 Top 5 Products by Sales
- 📅 Year Slicer
- 👥 Customer Segment Slicer

---

# 💡 Key Business Insights

### 📌 Sales Performance

- Total Sales reached **2.30 Million** across **9,994 transactions**.
- Sales increased consistently after 2015, with **2017 recording over 20% Year-over-Year growth**.

### 📌 Category Performance

- **Technology** generated the highest sales (**836K**) and highest profit.
- Furniture generated strong sales but significantly lower profit margins.

### 📌 Regional Performance

- **West Region** contributed the highest sales (**725K**).
- California was the highest-performing state.
- Texas generated high sales but recorded negative profits.

### 📌 Product Performance

Top-performing product:

- Canon imageCLASS 2200 Advanced Copier

Highest Sales:

- **61.6K**

Several furniture products generated losses despite high sales.

### 📌 Discount Analysis

The analysis showed a strong relationship between discount and profitability.

- Discounts up to **20%** remained profitable.
- Discounts above **30%** reduced profit significantly.
- **80% discounts resulted in the largest losses.**

### 📌 Customer Segment

- Consumer customers generated the highest overall revenue.
- Corporate and Home Office segments showed higher average order values.

---

# 🚀 Skills Demonstrated

- Data Cleaning
- Data Wrangling
- Feature Engineering
- Exploratory Data Analysis (EDA)
- SQL Analytics
- CTEs
- Window Functions
- LAG()
- ROW_NUMBER()
- RANK()
- KPI Development
- Power BI
- DAX
- Dashboard Design
- Business Intelligence
- Business Analytics
- Data Storytelling

---

# 📌 Business Recommendations

- Reduce excessive discounting on loss-making products.
- Review pricing strategy for Tables and Bookcases.
- Focus marketing efforts on Technology products.
- Expand successful strategies from the West region to other markets.
- Optimize discount policies to improve profitability while maintaining sales growth.

---

# 🔮 Future Improvements

- Connect Power BI directly to a live SQL database.
- Build sales forecasting using Machine Learning.
- Implement automated dashboard refresh.
- Create drill-through pages for customer and product analysis.

---

# 👨‍💻 Author

**Pavan Kumar Reddy K P**

Python • SQL • Power BI • Data Analytics
