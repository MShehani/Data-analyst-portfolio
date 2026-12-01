-- ============================================================================
-- Northwind Traders: B2B E-Commerce & Supply Chain SQL Analysis
-- Author: Madhushika Shehani
-- Database: MySQL (northwind_traders)
-- ============================================================================

USE northwind_traders;

-- ----------------------------------------------------------------------------
-- Q1: Overall Business KPIs (Total Orders, Active Customers, Units Sold, Revenue)
-- Note: Accounts for line-item discounts: unitPrice * quantity * (1 - discount)
-- ----------------------------------------------------------------------------
SELECT 
    COUNT(DISTINCT o.orderID) AS total_orders,
    COUNT(DISTINCT o.customerID) AS active_customers,
    SUM(od.quantity) AS total_units_sold,
    ROUND(SUM(od.unitPrice * od.quantity * (1 - od.discount)), 2) AS total_revenue
FROM orders o
JOIN order_details od ON o.orderID = od.orderID;


-- ----------------------------------------------------------------------------
-- Q2: Top 5 Best-Selling Products by Net Revenue
-- ----------------------------------------------------------------------------
SELECT 
    p.productName,
    SUM(od.quantity) AS total_units_sold,
    ROUND(SUM(od.unitPrice * od.quantity * (1 - od.discount)), 2) AS total_revenue
FROM order_details od
JOIN products p ON od.productID = p.productID
GROUP BY p.productID, p.productName
ORDER BY total_revenue DESC
LIMIT 5;


-- ----------------------------------------------------------------------------
-- Q3: Revenue and Order Volume by Product Category
-- ----------------------------------------------------------------------------
SELECT 
    c.categoryName,
    COUNT(DISTINCT od.orderID) AS total_orders,
    ROUND(SUM(od.unitPrice * od.quantity * (1 - od.discount)), 2) AS category_revenue
FROM order_details od
JOIN products p ON od.productID = p.productID
JOIN categories c ON p.categoryID = c.categoryID
GROUP BY c.categoryID, c.categoryName
ORDER BY category_revenue DESC;


-- ----------------------------------------------------------------------------
-- Q4: Top 5 Customers by Total Spend and Country
-- ----------------------------------------------------------------------------
SELECT 
    c.companyName,
    c.country,
    COUNT(DISTINCT o.orderID) AS total_orders,
    ROUND(SUM(od.unitPrice * od.quantity * (1 - od.discount)), 2) AS total_spent
FROM customers c
JOIN orders o ON c.customerID = o.customerID
JOIN order_details od ON o.orderID = od.orderID
GROUP BY c.customerID, c.companyName, c.country
ORDER BY total_spent DESC
LIMIT 5;


-- ----------------------------------------------------------------------------
-- Q5: Shipping & Logistics Performance (Late Shipments & Average Freight Cost)
-- ----------------------------------------------------------------------------
SELECT 
    s.companyName AS shipper_name,
    COUNT(o.orderID) AS total_orders,
    SUM(CASE WHEN o.shippedDate > o.requiredDate THEN 1 ELSE 0 END) AS late_orders,
    ROUND(AVG(o.freight), 2) AS avg_freight_cost
FROM orders o
JOIN shippers s ON o.shipperID = s.shipperID
GROUP BY s.shipperID, s.companyName
ORDER BY late_orders DESC;


-- ----------------------------------------------------------------------------
-- Q6: Employee Sales Performance Ranking (Window Function: RANK)
-- ----------------------------------------------------------------------------
SELECT 
    e.employeeName,
    e.title,
    COUNT(DISTINCT o.orderID) AS orders_handled,
    ROUND(SUM(od.unitPrice * od.quantity * (1 - od.discount)), 2) AS total_sales,
    RANK() OVER (ORDER BY SUM(od.unitPrice * od.quantity * (1 - od.discount)) DESC) AS sales_rank
FROM employees e
JOIN orders o ON e.employeeID = o.employeeID
JOIN order_details od ON o.orderID = od.orderID
GROUP BY e.employeeID, e.employeeName, e.title;


-- ----------------------------------------------------------------------------
-- Q7: Monthly Revenue & Month-over-Month (MoM) Growth % (CTE + LAG)
-- ----------------------------------------------------------------------------
WITH monthly_sales AS (
    SELECT 
        DATE_FORMAT(o.orderDate, '%Y-%m') AS order_month,
        ROUND(SUM(od.unitPrice * od.quantity * (1 - od.discount)), 2) AS revenue
    FROM orders o
    JOIN order_details od ON o.orderID = od.orderID
    GROUP BY DATE_FORMAT(o.orderDate, '%Y-%m')
)
SELECT 
    order_month,
    revenue,
    LAG(revenue) OVER (ORDER BY order_month) AS prev_month_revenue,
    ROUND(((revenue - LAG(revenue) OVER (ORDER BY order_month)) / LAG(revenue) OVER (ORDER BY order_month)) * 100, 2) AS mom_growth_pct
FROM monthly_sales
ORDER BY order_month;


-- ----------------------------------------------------------------------------
-- Q8: Top 2 Products in Each Category (CTE + DENSE_RANK PARTITION BY)
-- ----------------------------------------------------------------------------
WITH category_product_sales AS (
    SELECT 
        c.categoryName,
        p.productName,
        ROUND(SUM(od.unitPrice * od.quantity * (1 - od.discount)), 2) AS revenue,
        DENSE_RANK() OVER (
            PARTITION BY c.categoryName 
            ORDER BY SUM(od.unitPrice * od.quantity * (1 - od.discount)) DESC
        ) AS category_rank
    FROM order_details od
    JOIN products p ON od.productID = p.productID
    JOIN categories c ON p.categoryID = c.categoryID
    GROUP BY c.categoryName, p.productName
)
SELECT 
    categoryName,
    productName,
    revenue,
    category_rank
FROM category_product_sales
WHERE category_rank <= 2
ORDER BY categoryName, category_rank;
