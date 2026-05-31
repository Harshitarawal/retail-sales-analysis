# 🛒 Retail Sales Data Analysis

> **End-to-end SQL + Python analytics project** — transforming 5,000+ retail transactions into actionable business intelligence.

[![Python](https://img.shields.io/badge/Python-3.10+-3776AB?style=flat&logo=python&logoColor=white)](https://python.org)
[![SQL](https://img.shields.io/badge/SQL-MySQL%20%2F%20SQLite-orange?style=flat&logo=mysql&logoColor=white)](https://mysql.com)
[![Pandas](https://img.shields.io/badge/Pandas-2.0+-150458?style=flat&logo=pandas)](https://pandas.pydata.org)
[![Matplotlib](https://img.shields.io/badge/Matplotlib-Seaborn-11557c?style=flat)](https://matplotlib.org)
[![Status](https://img.shields.io/badge/Status-Complete-brightgreen?style=flat)]()

---

## 📌 Project Overview

This project performs a **comprehensive retail sales analysis** on a 5,000-record transactional dataset spanning two years. It mirrors the kind of analytics work done in real retail intelligence environments — extracting KPIs, identifying revenue drivers, and surfacing strategic business recommendations.

---

## 🎯 Problem Statement

A retail business with operations across 5 regions, 7 product categories, and 3 sales channels needed to answer:

- **Which categories and products drive the most revenue?**
- **How does performance vary by region and channel?**
- **What is the impact of discounting on revenue and returns?**
- **Are there seasonal patterns we should plan inventory around?**

---

## 💼 Business Objective

| Goal | Metric |
|------|--------|
| Identify top-performing products | Revenue by product/category |
| Optimize regional marketing spend | Revenue & AOV by region |
| Reduce return rates | Return rate % by category |
| Improve discount strategy | Discount effectiveness analysis |
| Enable seasonal planning | Monthly & quarterly trend analysis |

---

## 🔧 Methodology

```
Raw CSV Data
    │
    ▼
Data Cleaning & Validation
(duplicates, nulls, type casting)
    │
    ▼
Feature Engineering
(profit margin, cost estimate, time features)
    │
    ▼
KPI Computation
(Total Revenue, AOV, Return Rate, etc.)
    │
    ▼
SQL Analytics Queries
(12 optimized queries for aggregation & segmentation)
    │
    ▼
Visual Storytelling
(7 publication-quality charts)
    │
    ▼
Business Insights Report
```

---

## 📊 Key KPIs Tracked

| KPI | Description |
|-----|-------------|
| **Total Revenue** | Sum of all net revenue after discounts |
| **AOV** | Average Order Value = Total Revenue / Orders |
| **Return Rate %** | % of orders flagged as returned |
| **Profit Margin %** | Gross profit as % of revenue (estimated) |
| **Discount Impact** | Total discount given vs. revenue retained |
| **QoQ Growth** | Quarter-over-Quarter revenue growth rate |

---

## 📁 Project Structure

```
retail-sales-analysis/
│
├── data/
│   ├── retail_sales.csv          # Main dataset (5,000 records)
│   └── generate_data.py          # Script to regenerate dataset
│
├── src/
│   ├── analysis.py               # Main EDA + visualization code
│   └── queries.sql               # 12 optimized SQL queries
│
├── notebooks/
│   └── retail_sales_eda.ipynb    # Full Jupyter analysis notebook
│
├── visuals/
│   ├── 00_kpi_dashboard.png      # KPI summary cards
│   ├── 01_revenue_by_category.png
│   ├── 02_monthly_revenue_trend.png
│   ├── 03_region_performance.png
│   ├── 04_channel_payment.png
│   ├── 05_top_products.png
│   └── 06_profit_margin_heatmap.png
│
├── reports/
│   └── business_insights.txt     # Auto-generated insights report
│
├── main.py                        # Entry point
├── requirements.txt
├── Dockerfile
├── .gitignore
└── README.md
```

---

## 🚀 Getting Started

### Prerequisites
- Python 3.10+
- pip

### Installation

```bash
# Clone the repository
git clone https://github.com/harshitarawal/retail-sales-analysis.git
cd retail-sales-analysis

# Install dependencies
pip install -r requirements.txt

# Run the full analysis
python main.py
```

### Run in Jupyter
```bash
jupyter notebook notebooks/retail_sales_eda.ipynb
```

---

## 📈 Key Findings

- **Electronics** contributes ~42% of total revenue, driven by Laptops and Smartphones
- **West region** leads in both revenue and customer count
- **Mobile App** is the top-performing sales channel
- **Return rate** is 7.8% — above the 5% benchmark, warranting attention in Electronics
- **Discounts >15%** show diminishing revenue returns — capping at 10% is recommended
- **April** is the best-performing month; strong Q4 seasonality observed

---

## 🛠️ Technologies Used

| Tool | Purpose |
|------|---------|
| **Python 3.10** | Core analysis language |
| **Pandas** | Data wrangling & aggregation |
| **NumPy** | Numerical computations |
| **Matplotlib / Seaborn** | Data visualization |
| **SQL (MySQL/SQLite)** | Analytical queries & aggregations |
| **Jupyter Notebook** | Interactive exploration |

---

## 🖼️ Sample Visuals

> *(Screenshots from the `/visuals/` folder)*

| KPI Dashboard | Revenue by Category |
|:---:|:---:|
| ![KPI](visuals/00_kpi_dashboard.png) | ![Cat](visuals/01_revenue_by_category.png) |

| Monthly Trend | Region Performance |
|:---:|:---:|
| ![Trend](visuals/02_monthly_revenue_trend.png) | ![Region](visuals/03_region_performance.png) |

---

## 🔮 Future Improvements

- [ ] Connect to live MySQL database using SQLAlchemy
- [ ] Build interactive Power BI dashboard
- [ ] Add customer RFM (Recency, Frequency, Monetary) segmentation
- [ ] Implement forecasting using Prophet or ARIMA
- [ ] Deploy as a Streamlit web app

---

## 👩‍💻 Author

**Harshita Rawal**
- 📧 rawalharshita78@gmail.com
- 💼 [LinkedIn](https://linkedin.com/in/harshita-rawal)
- 🎓 B.Sc. Data Science | Analyst Trainee @ Cognizant

---

> *This project demonstrates production-level retail analytics skills including data cleaning, SQL query optimization, KPI tracking, and visual storytelling — aligned with real-world business intelligence requirements.*
