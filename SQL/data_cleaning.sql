
-- =====================================================
-- Project: Sales Performance Analysis
-- Database: SuperstoreDB
-- Table: dbo.Superstore_Clean
-- Tool: Microsoft SQL Server
-- Purpose: Data quality checks and validation
-- =====================================================

USE SuperstoreDB;
GO

-- 1. Check total number of records
SELECT COUNT(*) AS Total_Rows
FROM dbo.Superstore_Clean;
GO

-- 2. Check duplicate Row_ID values
SELECT
    Row_ID,
    COUNT(*) AS Duplicate_Count
FROM dbo.Superstore_Clean
GROUP BY Row_ID
HAVING COUNT(*) > 1;
GO

-- 3. Check missing values in important columns
SELECT
    SUM(CASE WHEN Order_ID IS NULL THEN 1 ELSE 0 END) AS Missing_Order_ID,
    SUM(CASE WHEN Order_Date IS NULL THEN 1 ELSE 0 END) AS Missing_Order_Date,
    SUM(CASE WHEN Customer_ID IS NULL THEN 1 ELSE 0 END) AS Missing_Customer_ID,
    SUM(CASE WHEN Product_ID IS NULL THEN 1 ELSE 0 END) AS Missing_Product_ID,
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS Missing_Sales,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END) AS Missing_Profit
FROM dbo.Superstore_Clean;
GO

-- 4. Check invalid date sequences
SELECT *
FROM dbo.Superstore_Clean
WHERE Ship_Date < Order_Date;
GO

-- 5. Check invalid numerical values
SELECT *
FROM dbo.Superstore_Clean
WHERE Sales < 0
   OR Quantity <= 0
   OR Discount < 0
   OR Profit IS NULL;
GO

-- 6. Check discount distribution
SELECT
    Discount,
    COUNT(*) AS Number_Of_Orders
FROM dbo.Superstore_Clean
GROUP BY Discount
ORDER BY Discount;
GO

-- 7. Review the cleaned dataset
SELECT TOP 10 *
FROM dbo.Superstore_Clean;
GO
