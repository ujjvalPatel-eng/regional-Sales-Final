USE Retail_Analysis;

-- 1. Q3 Region Sales
DROP TABLE IF EXISTS Q3_Region_Sales;

CREATE TABLE Q3_Region_Sales AS
SELECT
    Region,
    SUM(TotalAmount) AS Total_Sales
FROM RetailTransactions
WHERE Date >= '2026-07-01'
  AND Date < '2026-10-01'
GROUP BY Region;


-- 2. Top 5 Products
DROP TABLE IF EXISTS Top_5_Products;

CREATE TABLE Top_5_Products AS
SELECT
    ProductName,
    SUM(Quantity) AS Total_Quantity_Sold,
    SUM(TotalAmount) AS Total_Revenue
FROM RetailTransactions
GROUP BY ProductName
ORDER BY Total_Revenue DESC
LIMIT 5;


-- 3. Monthly Sales Trend
DROP TABLE IF EXISTS Monthly_Sales_Trend;

CREATE TABLE Monthly_Sales_Trend AS
SELECT
    YEAR(Date) AS Sales_Year,
    MONTH(Date) AS Sales_Month,
    SUM(TotalAmount) AS Monthly_Sales
FROM RetailTransactions
GROUP BY YEAR(Date), MONTH(Date);


-- 4. Region Sales Contribution
DROP TABLE IF EXISTS Region_Sales_Contribution;

CREATE TABLE Region_Sales_Contribution AS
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
GROUP BY Region;


-- 5. Online vs Offline Monthly Sales
DROP TABLE IF EXISTS Channel_Monthly_Sales;

CREATE TABLE Channel_Monthly_Sales AS
SELECT
    YEAR(Date) AS Sales_Year,
    MONTH(Date) AS Sales_Month,
    SalesChannel,
    SUM(TotalAmount) AS Total_Sales
FROM RetailTransactions
GROUP BY YEAR(Date), MONTH(Date), SalesChannel;


-- 6. Category Sales Trend
DROP TABLE IF EXISTS Category_Sales_Trend;

CREATE TABLE Category_Sales_Trend AS
SELECT
    Category,
    YEAR(Date) AS Sales_Year,
    MONTH(Date) AS Sales_Month,
    SUM(TotalAmount) AS Monthly_Sales
FROM RetailTransactions
GROUP BY Category, YEAR(Date), MONTH(Date);


-- 7. Repeat Customers
DROP TABLE IF EXISTS Repeat_Customers;

CREATE TABLE Repeat_Customers AS
SELECT
    CustomerID,
    COUNT(DISTINCT TransactionID) AS Total_Purchases,
    SUM(TotalAmount) AS Total_Spending
FROM RetailTransactions
GROUP BY CustomerID
HAVING COUNT(DISTINCT TransactionID) > 10;