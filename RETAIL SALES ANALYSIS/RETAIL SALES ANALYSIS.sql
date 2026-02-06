create database Superstore;
use Superstore;

CREATE TABLE superstore (
    Row_ID INT,
    Order_ID VARCHAR(20),
    Ship_Mode VARCHAR(50),
    Customer_ID VARCHAR(20),
    Customer_Name VARCHAR(100),
    Segment VARCHAR(50),
    Country VARCHAR(50),
    City VARCHAR(50),
    State VARCHAR(50),
    Postal_Code INT,
    Region VARCHAR(50),
    Product_ID VARCHAR(20),
    Category VARCHAR(50),
    Sub_Category VARCHAR(50),
    Product_Name VARCHAR(200),
    Sales DECIMAL(10,2),
    Quantity INT,
    Discount DECIMAL(4,2),
    Profit DECIMAL(10,2)
);

-- Check Data Loaded
SELECT COUNT(*) FROM superstore;
SELECT * FROM superstore LIMIT 5;



-- ⃣ Total Sales & Profit
SELECT 
    SUM(Sales) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore;

-- Sales by Category
SELECT 
    Category,
    SUM(Sales) AS Revenue
FROM superstore
GROUP BY Category
ORDER BY Revenue DESC;

-- Profit by Region
SELECT 
    Region,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Region
ORDER BY Total_Profit DESC;



-- Top 10 Customers by Spending
SELECT 
    Customer_Name,
    SUM(Sales) AS Total_Spent
FROM superstore
GROUP BY Customer_Name
ORDER BY Total_Spent DESC
LIMIT 10;

-- Top 10 Products by Sales
SELECT 
    Product_Name,
    SUM(Sales) AS Revenue
FROM superstore
GROUP BY Product_Name
ORDER BY Revenue DESC
LIMIT 10;

-- Discount Impact on Profit
SELECT 
    Discount,
    AVG(Profit) AS Avg_Profit
FROM superstore
GROUP BY Discount
ORDER BY Discount;


-- Shows higher discount → lower profit trend


-- Sales by Customer Segment
SELECT 
    Segment,
    SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY Segment;
-- Loss Making Sub-Categories
SELECT 
    Sub_Category,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Sub_Category
ORDER BY Total_Profit ASC
LIMIT 10;
