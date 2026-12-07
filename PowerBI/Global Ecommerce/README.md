# 🛒 Global E-Commerce Retail Analytics & RFM Segmentation (Capstone Project)

An end-to-end **Data Analytics Capstone Project** combining **Python (Data Cleaning & RFM Modeling)**, **MySQL (Relational Database & Advanced SQL)**, and **Power BI (Interactive Star-Schema Dashboard)** to analyze online retail transactions, uncover revenue drivers, and segment customers for targeted retention strategies.

---

## 📊 Executive Summary & Key Metrics
- **Raw Dataset:** 541,909 transactions → **Cleaned Dataset:** **392,692** valid transactions
- **Total Revenue:** **\$8,887,208.89 (\$8.89M)**
- **Unique Customers:** **4,338**
- **Average Order Value (AOV):** **\$479.56**
- **Geographic Reach:** Multi-country retail sales led by the **United Kingdom (\$7.29M)**

---

## 🛠️ Tech Stack & Architecture
1. **Python (`Pandas`, `NumPy`, `Matplotlib`, `Seaborn`):**
   - Removed missing `CustomerID` records, cancelled invoices (`C` prefix), and invalid quantities/prices.
   - Engineered `TotalPrice` (`Quantity * UnitPrice`) and built an **RFM (Recency, Frequency, Monetary)** scoring model (`1–5` quantiles) to classify 4,338 customers into 5 actionable segments.
2. **MySQL (`02_mysql_setup_and_load.sql`, `03_advanced_sql_analysis.sql`):**
   - Designed normalized tables and bulk-loaded 392,692 transaction rows + 4,338 customer segment rows.
   - Performed **Month-over-Month (MoM) Revenue Growth** analysis using `LAG()` window functions and **Cohort Retention Analysis** using CTEs.
3. **Power BI (`Global_Ecommerce_Capstone.pbix`):**
   - Built a **Star Schema** data model (`Calendar` dimension table + `cleaned_retail` fact table + `rfm_customer_segments` dimension table).
   - Created custom **DAX measures** (`Total Revenue`, `Total Orders`, `Unique Customers`, `Avg Order Value`, `Prev Year Revenue`, `YoY Growth %`).
   - Designed a **3-page interactive report** with custom navigation buttons, slicers (`Year`, `Segment`), and **Drill-Through** capability.

---

## 🖥️ Dashboard Preview

### 1. Executive Sales Dashboard
![Executive Sales Dashboard](executive_sales_preview.png)

### 2. RFM Customer Segmentation
![RFM Segments Dashboard](rfm_segments_preview.png)

### 3. Country Performance (Drill-Through Details)
![Country Details Dashboard](country_details_preview.png)

---

## 💡 Key Business Insights & Recommendations

### 1. Revenue Concentration & Seasonality
- **Q4 Peak:** Revenue surges sharply from **September to November**, peaking in **November** ahead of the holiday season, before dropping in December.
- **Geographic Dominance:** The **United Kingdom** generates **\$7.29M (~82% of total revenue)** across **17K orders**, followed by **Netherlands, EIRE, Germany, France, and Australia**.
- **Recommendation:** Concentrate Q4 inventory and ad spend in September–November, and run localized expansion campaigns in top-performing EU markets (Netherlands, Germany, France).

### 2. RFM Customer Segmentation Insights
| Segment | Customers | Total Revenue | Avg Order Value |
| :--- | :---: | :---: | :---: |
| **Champions** | 797 | \$4,897,939.91 | \$542.71 |
| **Loyal Customers** | 1,191 | \$2,453,967.03 | \$409.68 |
| **At Risk** | 859 | \$640,147.79 | \$370.46 |
| **Potential Loyalists** | 665 | \$499,604.37 | \$518.80 |
| **Lost / Hibernating** | 826 | \$395,549.79 | \$478.87 |

- **Pareto Effect:** **Champions** represent only **18.4%** of customers (797) but drive **55.1% (\$4.90M)** of total revenue with the highest AOV (**\$542.71**).
- **High-Value Churn Risk:** **At Risk** customers (859) previously spent **\$640K+** — winning back even 20% of them unlocks **\$128K+** in recoverable revenue.
- **Recommendation:**
  - **Champions:** Offer VIP early access and loyalty rewards (no heavy discounting needed).
  - **At Risk:** Trigger automated win-back email campaigns with time-limited incentives.
  - **Potential Loyalists:** Cross-sell high-margin items using their strong AOV (\$518.80).

---

## 📁 Repository Structure
- `01_Data_Cleaning_and_RFM_Segmentation.ipynb` — Python data cleaning, EDA, and RFM segmentation notebook
- `02_mysql_setup_and_load.sql` — MySQL database & table setup script
- `03_advanced_sql_analysis.sql` — MoM growth (`LAG`) & Cohort Retention SQL queries
- `rfm_customer_segments.csv` — Customer-level RFM scores and segments (4,338 rows)
- `rfm_segmentation_chart.png` — Python visualization of RFM segments
- `Global_Ecommerce_Capstone.pbix` — Interactive 3-page Power BI dashboard
- `executive_sales_preview.png` / `rfm_segments_preview.png` / `country_details_preview.png` — Dashboard previews
