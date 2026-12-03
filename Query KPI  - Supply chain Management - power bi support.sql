use supply_chain_management ; 

-- Total Revenue (in Millions)
SELECT 
    ROUND(SUM(Revenue) / 1000000, 2) AS Total_Revenue_M
FROM Fact_orders;

-- Gross Margin (%)
SELECT 
    ROUND(((SUM(Revenue) - SUM(COGS)) / NULLIF(SUM(Revenue), 0)) * 100, 2) AS Gross_Margin_Pct
FROM Fact_orders;

-- On-Time Delivery % (OTD)
SELECT 
    ROUND(
        (SUM(CASE WHEN Delay_Days <= 0 THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0)) * 100,
        2
    ) AS OTD_Pct
FROM Fact_orders;

-- Fill Rate (%)

SELECT 
    ROUND(AVG(Fill_Rate_Pct), 2) AS Fill_Rate_Pct
FROM Fact_orders;

-- Average Delay Days
SELECT
    ROUND(AVG(Delay_Days), 2) AS Avg_Delay_Days
FROM Fact_Orders
WHERE Delay_Days > 0;

-- Shipping Cost % of Revenue
SELECT 
    ROUND((SUM(Shipping_Cost) / NULLIF(SUM(Revenue), 0)) * 100, 2) AS Shipping_Cost_Pct_Of_Revenue
FROM Fact_orders;


-- CHART 1: Revenue Share by Region

SELECT
    c.Customer_Region AS Region,
    ROUND(SUM(o.Revenue), 2) AS Total_Revenue,
    ROUND(
        SUM(o.Revenue) * 100.0 /
        (SELECT SUM(Revenue) FROM Fact_Orders),
        2
    ) AS Revenue_Percentage
FROM Fact_Orders o
JOIN Dim_Customer c
    ON o.Customer_ID = c.Customer_ID
GROUP BY c.Customer_Region
ORDER BY Total_Revenue DESC;


-- CHART 2: Revenue by Customer Segment

SELECT 
    c.Customer_Segment,
    ROUND(SUM(o.Revenue) / 1000000, 2) AS Revenue_M
FROM Fact_orders o
JOIN Dim_Customer c 
    ON o.Customer_ID = c.Customer_ID
GROUP BY c.Customer_Segment
ORDER BY Revenue_M DESC;

-- CHART 3: Gross Margin % by Category

SELECT
    p.Category,
    ROUND(
        (SUM(o.Revenue) - SUM(o.COGS))
        * 100.0 / SUM(o.Revenue),
        2
    ) AS Gross_Margin_Percent
FROM Fact_Orders o
JOIN Dim_Product p
    ON o.Product_ID = p.Product_ID
GROUP BY p.Category
ORDER BY Gross_Margin_Percent DESC;


-- CHART 4: Average Transit Time by Mode

SELECT
    Ship_Mode,
    ROUND(AVG(Transit_Days), 2) AS Avg_Transit_Days
FROM Fact_Orders
GROUP BY Ship_Mode
ORDER BY Avg_Transit_Days DESC;


-- CHART 5: Delivery Status Mix
SELECT
    Delivery_Status,
    COUNT(Order_ID) AS Order_Count,
    ROUND(
        COUNT(Order_ID) * 100.0 / SUM(COUNT(Order_ID)) OVER (),
        2
    ) AS Pct_Of_Total
FROM Fact_Orders
GROUP BY Delivery_Status;



-- CHART 6: Top 10 Products by Revenue
SELECT
    p.Product_Name,
    ROUND(SUM(o.Revenue) / 1000000.0, 2) AS Total_Revenue_Millions
FROM Fact_Orders o
JOIN Dim_Product p
    ON o.Product_ID = p.Product_ID
GROUP BY p.Product_Name
ORDER BY Total_Revenue_Millions DESC
LIMIT 10;




