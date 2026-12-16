# Retail Sales & Customer Analytics

An end-to-end practice project analysing an electronics retailer (AVEXA) using **Excel, Python, MySQL and Power BI**.

## Dataset
8 datasets: 5,000 customers, 340 products, 30 stores, 150 employees, 15,000 orders, 30,000 order items, 15,000 payments and 800 returns.

## Project Phases
1. **Excel:** cleaned the data, built pivot tables, a cleaning log and a dashboard with KPI cards, charts and slicers.
2. **Python (Pandas):** cleaned and validated the data, merged it into one 30,000-row table, and created 9 EDA charts (membership, categories, order status, payment methods, monthly orders and more).
3. **MySQL:** built the `RetailAnalytics` database with 8 tables and keys, wrote queries (JOINs, GROUP BY, HAVING, CASE), created 5 views, and answered 15 business questions.
4. **Power BI:** built a data model and DAX measures (Total Revenue, Average Order Value, Return Rate %, Payment Success % and more), and a 5-page dashboard: Executive, Customer, Sales, Store Performance, and Returns & Payments.

## Data Quality Findings
- 37 invalid emails and 93 missing phone numbers
- 241 of 800 returns are dated before the order date
- 2,031 orders have no order items
- Payment amounts do not match order item totals

Issues were flagged and kept, not deleted.

## Files
- `RetailAnalytics_Dashboard.pbix`: Power BI dashboard
- `RETAIL_PROJECT.xlsx`: Excel cleaning and dashboard
- `01_DATA__CLEANING.ipynb`, `02_EDA.ipynb`: Python notebooks
- `phase-3 queries.sql`, `phase-3 _10-14_queries.sql`: MySQL queries
- `Project Documentation - Phases 1 to 4.docx`: full documentation
- `data/`: cleaned CSV files
- `screenshots/`: dashboard previews

## Tools
Excel, Python (Pandas, Matplotlib), MySQL, Power BI (DAX)

## Author
Midhun Krishna G | [LinkedIn](https://linkedin.com/in/midhunkrishna-g)
