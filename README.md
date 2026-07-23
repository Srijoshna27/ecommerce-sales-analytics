# 📊 E-Commerce Sales Analytics using SQL & Python

![SQL](https://img.shields.io/badge/SQL-PostgreSQL-blue)
![Python](https://img.shields.io/badge/Python-3.12-yellow)
![Pandas](https://img.shields.io/badge/Pandas-Data%20Analysis-purple)
![NumPy](https://img.shields.io/badge/NumPy-Scientific%20Computing-blue)
![Matplotlib](https://img.shields.io/badge/Matplotlib-Visualization-orange)
![Jupyter](https://img.shields.io/badge/Jupyter-Notebook-red)

> End-to-end Data Analytics project using SQL and Python to analyze customer behavior, product performance, sales trends, and generate business insights from 500K+ retail transactions.

## 📑 Table of Contents

- Project Overview
- Business Problem
- Business Objective
- Dataset
- Tools & Technologies
- Project Workflow
- Key Business Questions
- Project Highlights
- Key Insights
- Business Impact
- Business Recommendations
- Project Outcome
- Repository Structure
- Sample Visualizations
- Skills Demonstrated
- Future Improvements
- Author

---

## Project Overview

This project presents an end-to-end data analytics solution for an online retail business using SQL and Python.

The objective is to transform raw transactional data into meaningful business insights by analyzing sales performance, customer behavior, product demand, and revenue trends. The project follows a complete analytics workflow including data cleaning, feature engineering, SQL analysis, Python-based exploratory data analysis (EDA), visualization, and business recommendations.

---

## Business Problem

Retail businesses generate millions of transaction records every year. Without proper analysis, it becomes difficult to answer important business questions such as:

- Which products generate the highest revenue?
- Which customers contribute the most to sales?
- Which countries generate the highest revenue?
- How do sales change over time?
- How can businesses retain high-value customers?

This project answers these questions through data-driven analysis.

---

## Business Objective

The primary objective of this project is to help decision-makers understand business performance and customer purchasing patterns through data analysis, enabling data-driven strategies for revenue growth and customer retention.

---

## Dataset

Dataset: Online Retail Dataset from the UCI Machine Learning Repository.
Dataset Source: [UCI Online Retail Dataset](https://archive.ics.uci.edu/ml/datasets/online+retail)

The dataset contains transactional records of an online retail store between December 2010 and December 2011.

### Dataset Features

- Invoice Number
- Product Code
- Product Description
- Quantity
- Invoice Date
- Unit Price
- Customer ID
- Country

---

### Dataset Statistics

- 📦 Total Records: **541,909**
- 👥 Unique Customers: **4,338**
- 🛍️ Unique Products: **3,684**
- 🌍 Countries Covered: **38**
- 📅 Time Period: **December 2010 – December 2011**

---

## Tools & Technologies

### SQL

- PostgreSQL
- Views
- CTEs
- Window Functions
- Aggregate Functions

### Python

- Pandas
- NumPy
- Matplotlib

### Environment

- Jupyter Notebook

---

## Project Workflow

```text
Raw Dataset
      │
      ▼
Data Quality Assessment
      │
      ▼
Data Cleaning
      │
      ▼
Feature Engineering
      │
      ▼
SQL Business Analysis
      │
      ▼
Python Exploratory Data Analysis
      │
      ▼
Visualizations
      │
      ▼
Business Insights
      │
      ▼
Business Recommendations
```

This project combines SQL for business reporting and Python for exploratory data analysis (EDA), enabling both technical analysis and business-driven decision making.

---

## Key Business Questions

This project answers the following business questions:

1. What is the total revenue generated?
2. How many orders and customers does the business have?
3. What is the monthly revenue trend?
4. Which products generate the highest revenue?
5. Which countries contribute the most revenue?
6. Who are the highest-value customers?
7. How many customers are repeat buyers?
8. What is the average order value?
9. How should customers be segmented?
10. How does revenue change month-over-month?

---

## Project Highlights

- ✔ Cleaned and analyzed **541,909** retail transactions.
- ✔ Solved **10 real-world business questions** using SQL and Python.
- ✔ Performed feature engineering and exploratory data analysis (EDA).
- ✔ Built insightful visualizations to communicate business performance.
- ✔ Delivered actionable recommendations for customer retention and sales growth.

---

## Key Insights

- 💰 Total Revenue Generated: **£8.89 Million**
- 🛒 Total Orders Processed: **18,532**
- 👥 Active Customers: **4,338**
- 📦 Average Order Value: **£479.56**
- ⭐ High Value Customers contribute **41.07%** of total revenue.
- 🇬🇧 United Kingdom is the largest revenue-generating market.
- 📈 Sales reached their highest level during **November**, indicating strong holiday-season demand.
- 🎯 Revenue is concentrated among a relatively small group of loyal customers.

---

## Business Impact

This analysis can help businesses:

✅ Improve customer retention strategies

✅ Optimize inventory planning

✅ Identify high-performing products

✅ Prepare inventory before seasonal demand

✅ Support data-driven marketing decisions

---

## Business Recommendations

- Retain high-value customers through personalized offers and loyalty programs.
- Encourage medium-value customers to increase purchase frequency using targeted promotions.
- Maintain sufficient inventory for top-performing products to avoid stock shortages.
- Increase marketing and inventory planning before the holiday season, especially in November.
- Expand successful sales strategies to high-performing international markets.

---

## Project Outcome

This project demonstrates how SQL and Python can be combined to convert raw transactional data into meaningful business insights.

The analysis helps stakeholders understand customer purchasing behavior, identify revenue-generating products, monitor sales performance, and support strategic business decisions using data.

---

## Repository Structure

```text
E-Commerce-Sales-Analytics/
│
├── data/
│   ├── Online Retail.csv
│   └── Online Retail.xlsx
│
├── notebooks/
│   └── online_retail_eda.ipynb
│
├── sql/
│   ├── 01_data_quality.sql
│   └── 02_business_analysis.sql
│
├── screenshots/
│   ├── monthly_revenue.png
│   ├── top_products.png
│   ├── country_revenue.png
│   ├── customer_segmentation.png
│   ├── revenue_contribution.png
│   └── mom_revenue.png
│
├── README.md
└── requirements.txt
```

---

## Sample Visualizations

### Monthly Revenue Trend

This visualization highlights monthly revenue performance from December 2010 to December 2011, helping identify seasonal sales patterns and peak revenue months.

![Monthly Revenue](screenshots/monthly_revenue.png)

---

### Top Revenue-Generating Products

This visualization shows the top 10 products contributing the highest revenue, helping identify best-selling
items.

![Top Products](screenshots/top_products.png)

---

### Revenue by Country

This visualization compares revenue generated across countries to identify the largest markets.

![Country Revenue](screenshots/country_revenue.png)

---

### Customer Segmentation

This visualization groups customers based on purchase value to support targeted marketing strategies.

![Customer Segmentation](screenshots/customer_segmentation.png)

---

### Revenue Contribution by Customer Group

This visualization shows how much of the total revenue comes from high-value customers versus all other customers.

![Revenue Contribution](screenshots/revenue_contribution.png)

---

### Month-over-Month Revenue Change

This visualization highlights monthly increases and decreases in revenue, helping identify business growth trends.

![MoM Revenue](screenshots/mom_revenue.png)

---

## Skills Demonstrated

- SQL (PostgreSQL)
- Data Cleaning
- Feature Engineering
- Exploratory Data Analysis (EDA)
- Business Analytics
- Data Visualization
- Customer Segmentation
- Revenue Analysis
- Sales Trend Analysis
- Window Functions
- CTEs
- Business Reporting
- Pandas
- NumPy
- Matplotlib

---

## Future Improvements

- Develop an interactive Power BI dashboard.
- Build Customer Lifetime Value (CLV) models.
- Perform sales forecasting using Machine Learning.
- Predict customer churn using classification models.

---

## Author

### Bangari Srijoshna

B.Tech, Computer Science and Engineering  
National Institute of Technology Agartala

## Contact

I'm always open to connecting with fellow learners, recruiters, and professionals in Data Analytics and Data Science.

**LinkedIn**  
[Bangari Srijoshna](https://linkedin.com/in/bangarisrijoshna)

Thank you for visiting this repository!
