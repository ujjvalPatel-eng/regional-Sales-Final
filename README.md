
# Retail Sales Analysis

## Project Overview

The Retail Sales Analysis project focuses on analyzing retail transaction data using MySQL, Excel, and Power BI. The objective is to identify sales trends, evaluate regional and category-wise performance, analyze customer purchasing behavior, and generate actionable business insights.

This project demonstrates the application of SQL queries and Power BI visualizations to transform raw retail data into meaningful information for business decision-making.

## Dataset Description

The dataset used in this project is `RetailTransactions.csv`.

It contains retail transaction records with the following columns:

| Column Name | Description |
|---|---|
| TransactionID | Unique identifier for each transaction |
| Date | Date of the transaction |
| ProductName | Name of the product purchased |
| Category | Product category |
| Region | Region where the transaction occurred |
| SalesChannel | Online or Offline sales channel |
| Quantity | Number of units purchased |
| UnitPrice | Price per unit |
| TotalAmount | Total transaction amount |
| PaymentMode | Payment method used |
| CustomerID | Unique identifier for the customer |

## Tools and Technologies

- MySQL Workbench – Data storage, querying, and analysis
- Microsoft Power BI – Interactive dashboard creation and visualization
- Microsoft Excel – Data inspection and analysis
- SQL – Data aggregation and business analysis
- DAX – KPI calculations and measures

## Project Workflow

1. Imported the retail transaction dataset into MySQL Workbench.
2. Created the database and retail transactions table.
3. Defined the primary key and corrected the Date column datatype.
4. Performed SQL-based analysis to extract business insights.
5. Created summary tables for different analytical requirements.
6. Connected the MySQL database to Power BI.
7. Created KPI cards, charts, and slicers for interactive analysis.
8. Identified key sales trends and business insights.

## SQL Analysis

The following analyses were performed using SQL:

### 1. Regional Sales Analysis
Analyzed total sales across regions for the last quarter.

### 2. Top 5 Products by Revenue
Identified the five products generating the highest revenue.

### 3. Monthly Sales Trend
Analyzed monthly sales performance to identify trends and fluctuations.

### 4. Regional Sales Contribution
Calculated the percentage contribution of each region to overall sales.

### 5. Online vs Offline Sales Comparison
Compared monthly sales performance across online and offline channels.

### 6. Category Sales Trend
Evaluated sales trends across different product categories.

### 7. Repeat Customer Analysis
Identified customers who made more than 10 purchases.

## Power BI Dashboard

The Power BI dashboard provides an interactive overview of retail sales performance.

### Key Performance Indicators (KPIs)

- Total Sales
- Total Transactions
- Unique Customers
- Average Order Value

### Dashboard Visualizations

- Region-wise Sales Analysis
- Monthly Sales Trend
- Top 5 Products by Sales
- Category Performance Trend
- Sales Channel Distribution

### Interactive Filters

- Region
- Month
- Sales Channel

These slicers allow users to filter and analyze the data dynamically.

## Key Business Insights

1. **Best-Selling Product:** Biscuits emerged as the best-selling product, recording the highest sales among the products analyzed.

2. **Top Performing Categories:** Groceries and Beauty were identified as the top two product categories in terms of sales performance.

3. **Highest Performing Region:** The East region generated the highest sales, leading overall regional performance.

4. **Lowest Performing Region:** The West region recorded the lowest sales, indicating an opportunity to improve regional sales strategies.

5. **Monthly Sales Spike:** Grocery sales experienced a notable increase between March and April, suggesting a potential seasonal or period-specific sales trend.

## Project Deliverables

- `RetailTransactions.csv` – Retail transaction dataset
- MySQL SQL queries and summary tables
- Power BI interactive dashboard
- `Retail_Sales_Insights.txt` – Business insights derived from the analysis

## Conclusion

This project demonstrates how SQL and Power BI can be used to analyze retail sales data and generate meaningful business insights.

The analysis helps identify top-performing products, regional sales performance, category trends, and customer purchasing behavior. The interactive Power BI dashboard enables users to explore sales performance through dynamic filters and visualizations.

The project provides practical experience in data analysis, SQL querying, KPI development, dashboard design, and business intelligence.

## Author

Ujjval Patel
