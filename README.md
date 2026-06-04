# 🛒 Blinkit Data Analysis

## 📌 Project Overview
This project performs an end-to-end data analysis on Blinkit — India's Last Minute App — to uncover sales trends, outlet performance, and product insights using Python, SQL, and Power BI.

---

## 🎯 Objective
To analyze Blinkit's sales data and identify:
- Which outlet types and sizes drive the most revenue
- Which locations perform best
- How product categories and fat content affect sales
- Overall business performance through an interactive dashboard

---

## 🗂️ Dataset
- **Source:** Blinkit Sales Raw Data
- **Format:** CSV
- **Contents:** Outlet details, item types, fat content, sales figures, ratings, item visibility

---

## 🔧 Tools Used
| Tool | Purpose |
|---|---|
| Python (Pandas) | Data cleaning and preprocessing |
| MySQL | Data querying and analysis |
| Power BI | Interactive dashboard and visualization |

---

## 🧹 Data Cleaning (Python)
The raw dataset was messy and required the following cleaning steps:
- Removed null and missing values
- Fixed incorrect data types
- Renamed and standardized column names
- Removed duplicate records
- Formatted numerical columns for consistency

---

## 🔍 SQL Queries
Key business questions answered using SQL:
- Total sales by outlet type and location
- Average sales and ratings per outlet
- Item count by category
- Performance comparison across outlet sizes and tiers

---

## 📊 Dashboard Highlights (Power BI)

![Blinkit Dashboard](dashboard/dashboard_screenshot.png)

### Key KPIs:
- 💰 **Total Sales:** $1M
- 📦 **No. of Items:** 7,060
- ⭐ **Average Rating:** 4.0
- 💵 **Average Sales:** $141

### Key Insights:
- 🏪 **Medium outlets** generated the highest sales compared to small and high-size outlets
- 📍 **Tier 2 locations** earned the most income across all outlet tiers
- 🥗 Regular fat content products outsell low fat products (64.7% vs 35.3%)
- 🛒 Supermarket Type 1 is the top performing outlet type with $787K in total sales
- 🍎 Fruits, Snacks, and Household items are the top selling item categories

---

## 📁 Project Structure
```
blinkit-data-analysis/
├── data/
│   └── blinkit_raw.csv
├── notebooks/
│   └── data_cleaning.ipynb
├── sql/
│   └── queries.sql
└── dashboard/
    ├── blinkit_dashboard.pbix
    └── dashboard_screenshot.png
```

---

## 💡 Key Learnings
- Real world data is always messy — cleaning is 70% of the work
- Tier 2 cities are emerging as strong revenue contributors for quick commerce
- Dashboard filters and slicers make business insights instantly actionable

---

## 🙋‍♀️ Author
B.Selvanayaki
Aspiring Data Analyst | Python | SQL | Power BI  
📧 selvaworkspace31@gmail.com
🔗 https://www.linkedin.com/in/selvanayaki-b-8b767b371/
