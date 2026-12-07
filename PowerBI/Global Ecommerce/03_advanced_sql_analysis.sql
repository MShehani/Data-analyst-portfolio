-- ============================================================================
-- Global E-Commerce Capstone: Advanced SQL Business & Cohort Analysis
-- Author: Madhushika Shehani
-- Database: MySQL (global_ecommerce)
-- ============================================================================

USE global_ecommerce;

-- ----------------------------------------------------------------------------
-- Q1: Overall Business KPIs
-- ----------------------------------------------------------------------------
SELECT 
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    COUNT(DISTINCT CustomerID) AS unique_customers,
    SUM(Quantity) AS total_units_sold,
    ROUND(SUM(TotalPrice), 2) AS total_revenue,
    ROUND(SUM(TotalPrice) / COUNT(DISTINCT InvoiceNo), 2) AS avg_order_value
FROM transactions;


-- ----------------------------------------------------------------------------
-- Q2: Monthly Revenue & Month-over-Month (MoM) Growth % (CTE + LAG)
-- ----------------------------------------------------------------------------
WITH monthly_rev AS (
    SELECT 
        DATE_FORMAT(InvoiceDate, '%Y-%m') AS order_month,
        COUNT(DISTINCT InvoiceNo) AS orders,
        ROUND(SUM(TotalPrice), 2) AS revenue
    FROM transactions
    GROUP BY DATE_FORMAT(InvoiceDate, '%Y-%m')
)
SELECT 
    order_month,
    orders,
    revenue,
    LAG(revenue) OVER (ORDER BY order_month) AS prev_month_revenue,
    ROUND(((revenue - LAG(revenue) OVER (ORDER BY order_month)) / LAG(revenue) OVER (ORDER BY order_month)) * 100, 2) AS mom_growth_pct
FROM monthly_rev
ORDER BY order_month;


-- ----------------------------------------------------------------------------
-- Q3: RFM Customer Segment Revenue & Share % (Window Function: SUM OVER)
-- ----------------------------------------------------------------------------
SELECT 
    Segment,
    COUNT(*) AS customer_count,
    ROUND(AVG(Recency), 1) AS avg_recency_days,
    ROUND(AVG(Frequency), 1) AS avg_orders,
    ROUND(SUM(Monetary), 2) AS segment_revenue,
    ROUND(SUM(Monetary) * 100.0 / SUM(SUM(Monetary)) OVER (), 2) AS revenue_share_pct
FROM rfm_segments
GROUP BY Segment
ORDER BY segment_revenue DESC;


-- ----------------------------------------------------------------------------
-- Q4: Top 10 Countries by Revenue & Customer Penetration (RANK)
-- ----------------------------------------------------------------------------
SELECT 
    Country,
    COUNT(DISTINCT CustomerID) AS customers,
    COUNT(DISTINCT InvoiceNo) AS orders,
    ROUND(SUM(TotalPrice), 2) AS total_revenue,
    RANK() OVER (ORDER BY SUM(TotalPrice) DESC) AS country_rank
FROM transactions
GROUP BY Country
LIMIT 10;


-- ----------------------------------------------------------------------------
-- Q5: Top 10 Best-Selling Products by Revenue (DENSE_RANK)
-- ----------------------------------------------------------------------------
SELECT 
    StockCode,
    MAX(Description) AS product_name,
    SUM(Quantity) AS total_units_sold,
    ROUND(SUM(TotalPrice), 2) AS total_revenue,
    DENSE_RANK() OVER (ORDER BY SUM(TotalPrice) DESC) AS product_rank
FROM transactions
GROUP BY StockCode
LIMIT 10;


-- ----------------------------------------------------------------------------
-- Q6: Monthly Customer Cohort Retention Analysis (Advanced CTE + TIMESTAMPDIFF)
-- ----------------------------------------------------------------------------
WITH customer_first_purchase AS (
    SELECT 
        CustomerID,
        DATE_FORMAT(MIN(InvoiceDate), '%Y-%m-01') AS cohort_month
    FROM transactions
    GROUP BY CustomerID
),
customer_monthly_activity AS (
    SELECT DISTINCT
        t.CustomerID,
        c.cohort_month,
        DATE_FORMAT(t.InvoiceDate, '%Y-%m-01') AS activity_month,
        TIMESTAMPDIFF(MONTH, c.cohort_month, DATE_FORMAT(t.InvoiceDate, '%Y-%m-01')) AS month_number
    FROM transactions t
    JOIN customer_first_purchase c ON t.CustomerID = c.CustomerID
)
SELECT 
    DATE_FORMAT(cohort_month, '%Y-%m') AS cohort,
    COUNT(DISTINCT CASE WHEN month_number = 0 THEN CustomerID END) AS month_0,
    COUNT(DISTINCT CASE WHEN month_number = 1 THEN CustomerID END) AS month_1,
    COUNT(DISTINCT CASE WHEN month_number = 2 THEN CustomerID END) AS month_2,
    COUNT(DISTINCT CASE WHEN month_number = 3 THEN CustomerID END) AS month_3,
    COUNT(DISTINCT CASE WHEN month_number = 6 THEN CustomerID END) AS month_6
FROM customer_monthly_activity
GROUP BY cohort_month
ORDER BY cohort_month;
