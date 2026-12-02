# 📊 Northwind Traders: Executive Sales & Logistics Power BI Dashboard

An end-to-end **SQL + Power BI** Business Intelligence project analyzing retail sales, customer concentration, product categories, and shipping logistics for **Northwind Traders** across 7 interconnected tables.

---

## 🖼️ Dashboard Preview
![Northwind Traders Power BI Dashboard](dashboard_preview.png)

---

## 🎯 Project Overview & KPIs
Built on a **Star/Snowflake Schema Data Model** (`orders`, `order_details`, `customers`, `products`, `categories`, `employees`, `shippers`) with custom **DAX Measures**:
* **Total Revenue:** **$1.27M** (`$1,265,793.04` net of discounts)
* **Total Orders:** **830**
* **Average Order Value (AOV):** **$1,525.05**
* **Total Freight Cost:** **$64.94K** (`$64,942.69`)
* **Late Orders:** **37**

---

## 🔍 Key Business Insights
* **Top Revenue Categories:** **Beverages** ($267.87K) and **Dairy Products** ($234.51K) generate the largest share of net revenue.
* **Shipping & Logistics Bottleneck:** **United Package** handles the highest order volume (326 orders) but also accounts for the highest freight cost and the most late deliveries (16 late orders), compared to **Federal Shipping** (9 late) and **Speedy Express** (12 late, lowest freight cost).
* **VIP Customer Concentration:** **QUICK-Stop** (Germany), **Ernst Handel** (Austria), and **Save-a-lot Markets** (USA) lead all B2B accounts, each exceeding $104K in total spend.

---

## 🛠️ Power BI & Technical Skills Demonstrated
* **Power Query (ETL):** Promoted headers (`Use First Row as Headers`), cleaned data types, and prepared all 7 relational tables.
* **Data Modeling:** Connected 7 tables using 1-to-Many (`1:*`) relationships in a clean Star/Snowflake schema.
* **DAX Measures:**
  * `Total Revenue = SUMX(order_details, order_details[unitPrice] * order_details[quantity] * (1 - order_details[discount]))`
  * `Total Orders = DISTINCTCOUNT(orders[orderID])`
  * `Avg Order Value = DIVIDE([Total Revenue], [Total Orders])`
  * `Late Orders = CALCULATE(COUNTROWS(orders), orders[shippedDate] > orders[requiredDate])`
  * `Total Freight = SUM(orders[freight])`
* **Interactive UI/UX:** Dynamic dropdown slicers (`Year`, `categoryName`), Top-N customer leaderboard table, Donut chart, Line trend, and cross-filtering visuals.

---

## 📁 Project Files
* `Northwind_Sales_Logistics_Dashboard.pbix` — Complete Power BI Desktop workbook (Data Model, Power Query, DAX, and Report).
* `dashboard_preview.png` — High-resolution dashboard screenshot.
* `README.md` — Project documentation and insights.

---

## 👤 Author
* **Madhushika Shehani**  
* Aspiring Data Analyst
