# 📦 Northwind Traders: B2B E-Commerce & Supply Chain SQL Analysis

An end-to-end SQL data analysis project exploring sales performance, customer concentration, shipping logistics, and employee rankings using a multi-table relational database (**Northwind Traders**) in **MySQL**.

---

## 🎯 Business Objectives
To answer key operational and strategic questions across 7 interconnected tables (`orders`, `order_details`, `customers`, `products`, `categories`, `employees`, `shippers`):
1. What are the top-performing product categories and flagship products?
2. Who are the highest-value B2B customers and where are they located?
3. Which shipping partners have the highest freight costs and late-delivery rates?
4. How do sales representatives rank by revenue and order volume?
5. How does revenue trend month-over-month (MoM)?

---

## 🔍 Key Business Insights
* **Top Categories:** **Beverages** ($267,868.18 across 354 orders) and **Dairy Products** ($234,507.29 across 303 orders) are the top two revenue-generating categories.
* **Flagship Products:** **Côte de Blaye** ($141,396.74 in Beverages) and **Thüringer Rostbratwurst** ($80,368.67 in Meat & Poultry) lead their respective categories by a wide margin.
* **VIP Customer Concentration:** **QUICK-Stop** (Germany — $110,277.31), **Ernst Handel** (Austria — $104,874.98), and **Save-a-lot Markets** (USA — $104,361.95) are the top 3 B2B accounts, each generating over $100K.
* **Shipping Bottleneck:** **United Package** handles the most orders (326) but also has both the **highest average freight cost ($86.64)** and the **most late shipments (16)**. Meanwhile, **Federal Shipping** had only 9 late shipments and **Speedy Express** had the lowest average freight cost ($65.00).
* **Top Sales Rep:** **Margaret Peacock** ranks #1 with **$232,890.85** across 156 orders, followed by **Janet Leverling** ($202,812.84) and **Nancy Davolio** ($192,107.60).

---

## 💡 Business Recommendations
1. **Renegotiate Shipping Contracts:** Shift non-urgent or cost-sensitive shipments from **United Package** ($86.64 avg freight, 16 late orders) toward **Federal Shipping** (fewer delays) and **Speedy Express** (lowest cost) to reduce logistics costs and improve on-time delivery.
2. **VIP Account Retention:** Assign dedicated account management and volume-based loyalty incentives to top 3 customers (**QUICK-Stop**, **Ernst Handel**, **Save-a-lot Markets**).
3. **Inventory Prioritization:** Ensure consistent stock levels for high-margin category leaders like **Côte de Blaye** and **Raclette Courdavault**.

---

## 🛠️ SQL Skills Demonstrated
* **Multi-Table Joins:** `INNER JOIN` across 3+ normalized tables.
* **Aggregations & Business Logic:** `COUNT(DISTINCT ...)`, `SUM()`, `ROUND()`, `CASE WHEN` for late shipment tracking, and net revenue calculation accounting for discounts (`unitPrice * quantity * (1 - discount)`).
* **Common Table Expressions (CTEs):** `WITH` clauses for modular, readable queries.
* **Window Functions:** `RANK() OVER (...)`, `DENSE_RANK() OVER (PARTITION BY ...)`, and `LAG() OVER (...)` for Month-over-Month (MoM) revenue growth.

---

## 💡 Challenges & Learnings
* Handling CSV character encoding (`cp1252` vs `utf-8`) and empty date (`NULL`) values cleanly when building the MySQL schema.
* Remembering to account for line-item `discount` values when calculating net revenue instead of multiplying `unitPrice * quantity` alone.
* Using `CTE`s together with `LAG()` and `DENSE_RANK()` to keep complex analytical queries clean and easy to maintain.

---

## 📁 Project Files
* `01_database_setup.sql` — Database schema (`CREATE TABLE`) and data import script for all 7 tables.
* `02_business_analysis_queries.sql` — 8 structured SQL queries answering key business questions.
* `README.md` — Project documentation, insights, and recommendations.

---

## 👤 Author
* **Madhushika Shehani**  
* Aspiring Data Analyst
