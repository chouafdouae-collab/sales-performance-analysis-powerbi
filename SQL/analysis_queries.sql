
-- =====================================================
-- Project: Sales Performance Analysis
-- Database: SuperstoreDB
-- Table: dbo.Superstore_Clean
-- Purpose: Business Analysis
-- Tool: SQL Server
-- =====================================================

USE SuperstoreDB;
GO

-- 1. Overall Business Performance
SELECT
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity,
    AVG(Sales) AS Average_Sales,
    AVG(Profit) AS Average_Profit
FROM dbo.Superstore_Clean;
GO

-- 2. Sales and Profit by Category
SELECT
    Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.Superstore_Clean
GROUP BY Category
ORDER BY Total_Sales DESC;
GO

-- 3. Sales and Profit by Sub-Category
SELECT
    Sub_Category,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.Superstore_Clean
GROUP BY Sub_Category
ORDER BY Total_Sales DESC;
GO

-- 4. Annual Sales Performance
SELECT
    YEAR(Order_Date) AS Sales_Year,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.Superstore_Clean
GROUP BY YEAR(Order_Date)
ORDER BY Sales_Year;
GO

-- 5. Discount Impact on Profitability
SELECT
    Discount,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    AVG(Profit) AS Average_Profit
FROM dbo.Superstore_Clean
GROUP BY Discount
ORDER BY Discount;
GO

-- 6. Regional Sales Performance
SELECT
    Region,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.Superstore_Clean
GROUP BY Region
ORDER BY Total_Sales DESC;
GO

-- 7. Top 10 Products by Sales
SELECT TOP 10
    Product_Name,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.Superstore_Clean
GROUP BY Product_Name
ORDER BY Total_Sales DESC;
GO

-- 8. Customer Segment Analysis
SELECT
    Segment,
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM dbo.Superstore_Clean
GROUP BY Segment
ORDER BY Total_Sales DESC;
GO
