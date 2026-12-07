# 🌐 Global E-Commerce Retail Analytics & RFM Segmentation (Python + MySQL + Power BI)

An end-to-end **Data Analytics Capstone Project** built on **541,909 real-world e-commerce transactions** (`2010–2011`). This project demonstrates a complete industry workflow: **Python** for large-scale data cleaning and RFM customer segmentation, **MySQL** for relational storage and cohort/window-function analysis, and **Power BI** for a multi-page executive dashboard with Star Schema modeling, Time Intelligence DAX, and Drill-through.

---

## 🖼️ Dashboard Previews

### 1. Executive Sales Overview (Power BI)
![Executive Sales Dashboard](executive_sales_preview.png)

### 2. RFM Customer Segmentation (Power BI & Python)
![RFM Segments Dashboard](rfm_segments_preview.png)

---

## 🔄 End-to-End Architecture
```text
Raw Messy CSV (541,909 rows)
   │
   ▼  Stage 1: Python (Google Colab — Pandas, Matplotlib, Seaborn)
   • Removed 149,217 messy/cancelled/missing-ID rows → 392,692 clean rows
   • Engineered RFM (Recency, Frequency, Monetary) scores for 4,338 customers
   │
   ▼  Stage 2: SQL (MySQL — global_ecommerce)
   • Bulk loaded clean tables with indexes
   • Wrote CTEs, Window Functions (LAG, RANK, DENSE_RANK, SUM OVER), & Cohort Retention
   │
   ▼  Stage 3: Power BI (3-Page Interactive Report)
   • Star Schema (Calendar + cleaned_retail + rfm_customer_segments)
   • Time Intelligence DAX (YoY Growth %, Prev Year Revenue), World Map, Scatter Plot, & Drill-through
```

---

## 🔍 Key Business Insights
* **Pareto Principle in Action (RFM):** Just **797 `Champions` (18.4% of customers)** generate **$4,897,939.91 (55.11% of total $8.89M revenue)**, averaging **11.32 orders** and **8.02 days** recency.
* **Loyal Base & Retention Risk:** **1,191 `Loyal Customers`** contribute **27.61% ($2.45M)**, while **859 `At Risk` customers ($640K)** have not purchased in ~181 days on average.
* **Seasonal Peak:** Revenue and order volume surge sharply from **September through November** ahead of the holiday season.
* **Geographic Concentration:** The **United Kingdom** dominates total revenue, followed by **Netherlands, EIRE, Germany, and France**.

---

## 💡 Actionable Business Recommendations
1. **VIP Retention Program:** Provide early access, free shipping, or loyalty perks to the **797 `Champions`** who drive **55.1% of revenue**.
2. **Win-Back Campaign:** Target the **859 `At Risk` customers** with personalized time-limited discount vouchers before they churn into `Lost / Hibernating`.
3. **Q4 Inventory Scaling:** Pre-stock top-performing products (e.g., *Paper Craft Little Birdie*, *Regency Cakestand 3 Tier*, *White Hanging Heart T-Light Holder*) before the **September–November** surge.

---

## 📁 Project Files
* `01_Data_Cleaning_and_RFM_Segmentation.ipynb` — Python notebook for data cleaning, RFM scoring, and visualization.
* `02_mysql_setup_and_load.sql` — MySQL schema & bulk `LOAD DATA INFILE` script.
* `03_advanced_sql_analysis.sql` — 6 advanced SQL queries (KPIs, MoM Growth `LAG`, RFM Share `SUM OVER`, Top-N `RANK`, and Monthly Cohort Retention).
* `Global_Ecommerce_Capstone.pbix` — 3-page Power BI Desktop workbook (`Executive Sales`, `RFM Segments`, `Country Details` Drill-through).
* `rfm_segmentation_chart.png` — Python RFM distribution chart.
* `executive_sales_preview.png` & `rfm_segments_preview.png` — Power BI dashboard screenshots.

---

## 👤 Author
* **Madhushika Shehani**  
* Aspiring Data Analyst
