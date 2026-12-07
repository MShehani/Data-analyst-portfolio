-- ============================================================================
-- Global E-Commerce Capstone: MySQL Database Setup & Bulk CSV Load
-- ============================================================================

CREATE DATABASE IF NOT EXISTS global_ecommerce CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE global_ecommerce;

DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS rfm_segments;

CREATE TABLE transactions (
    InvoiceNo VARCHAR(20),
    StockCode VARCHAR(20),
    Description VARCHAR(255),
    Quantity INT,
    InvoiceDate DATETIME,
    UnitPrice DECIMAL(10, 2),
    CustomerID INT,
    Country VARCHAR(100),
    TotalPrice DECIMAL(12, 2),
    INDEX idx_customer (CustomerID),
    INDEX idx_date (InvoiceDate),
    INDEX idx_country (Country)
);

CREATE TABLE rfm_segments (
    CustomerID INT PRIMARY KEY,
    Recency INT,
    Frequency INT,
    Monetary DECIMAL(12, 2),
    Country VARCHAR(100),
    R_Score INT,
    F_Score INT,
    M_Score INT,
    RFM_Score INT,
    Segment VARCHAR(50)
);

LOAD DATA INFILE 'c:/Users/CTECH/Desktop/my project/Data analysis/Global Ecommerce/cleaned_retail.csv'
INTO TABLE transactions
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(InvoiceNo, StockCode, Description, Quantity, InvoiceDate, UnitPrice, CustomerID, Country, TotalPrice);

LOAD DATA INFILE 'c:/Users/CTECH/Desktop/my project/Data analysis/Global Ecommerce/rfm_customer_segments.csv'
INTO TABLE rfm_segments
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(CustomerID, Recency, Frequency, Monetary, Country, R_Score, F_Score, M_Score, RFM_Score, Segment);
