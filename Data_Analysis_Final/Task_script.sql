CREATE DATABASE Retail_Analysis;
USE Retail_Analysis;
SELECT * FROM RetailTransactions;
describe RetailTransactions;

ALTER TABLE RetailTransactions
ADD PRIMARY KEY (TransactionID);

USE Retail_Analysis;

ALTER TABLE RetailTransactions
MODIFY COLUMN Date DATE;

-- 1. 📊 Total sales amount per region for the last quarter.
SELECT
    Region,
    SUM(TotalAmount) AS Total_Sales
FROM RetailTransactions
WHERE Date >= '2026-07-01'
  AND Date < '2026-10-01'
GROUP BY Region
ORDER BY Total_Sales DESC;

-- 📦 Top 5 best-selling products (by revenue).
SELECT
    ProductName,
    SUM(Quantity) AS Total_Quantity_Sold,
    SUM(TotalAmount) AS Total_Revenue
FROM RetailTransactions
GROUP BY ProductName
ORDER BY Total_Revenue DESC
LIMIT 5;

-- 🛍️ Monthly sales trend across all regions.
SELECT YEAR(Date) AS Sales_Year,
    MONTH(Date) AS Sales_Month,
    SUM(TotalAmount) AS Monthly_Sales
FROM RetailTransactions
GROUP BY YEAR(Date), MONTH(Date)
ORDER BY Sales_Year, Sales_Month;

-- 🏆 Region-wise contribution to total sales (as a %)
SELECT
    Region,
    SUM(TotalAmount) AS Total_Sales,
    ROUND(
        SUM(TotalAmount) * 100.0 /
        (SELECT SUM(TotalAmount)
         FROM RetailTransactions),
        2
    ) AS Sales_Contribution_Percentage
FROM RetailTransactions
GROUP BY Region
ORDER BY Sales_Contribution_Percentage DESC;

-- 🔁 Compare Online vs Offline sales across all months
SELECT YEAR(Date) AS Sales_Year,
    MONTH(Date) AS Sales_Month,
    SalesChannel,
    SUM(TotalAmount) AS Total_Sales
FROM RetailTransactions
GROUP BY
    YEAR(Date),
    MONTH(Date),
    SalesChannel
ORDER BY
    Sales_Year,
    Sales_Month,
    SalesChannel;
    
-- 📈 Sales trend by Category – Which categories are rising/falling?
SELECT
    Category,
    YEAR(Date) AS Sales_Year,
    MONTH(Date) AS Sales_Month,
    SUM(TotalAmount) AS Monthly_Sales
FROM RetailTransactions
GROUP BY
    Category,
    YEAR(Date),
    MONTH(Date)
ORDER BY
    Category,
    Sales_Year,
    Sales_Month;
    
-- 🎯 List customers who purchased more than 10 times.
SELECT
    CustomerID,
    COUNT(DISTINCT TransactionID) AS Total_Purchases,
    SUM(TotalAmount) AS Total_Spending
FROM RetailTransactions
GROUP BY CustomerID
HAVING COUNT(DISTINCT TransactionID) > 10
ORDER BY Total_Purchases DESC;
