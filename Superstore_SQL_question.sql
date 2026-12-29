USE superstore_project;

-- =========================================================================
-- Q1. Business Overview: Poore store ki Total Sales, Profit aur Margin kya hai?
-- Purpose: Company ki overall financial health samajhne ke liye.
-- =========================================================================
SELECT 
    COUNT(*) AS Total_Orders,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Overall_Profit_Margin_Pct
FROM superstore;


-- =========================================================================
-- Q2. Category Performance: Kaunsa department sabse zyada munafa de raha hai?
-- Purpose: Technology, Furniture aur Office Supplies ki profitability compare karne ke liye.
-- =========================================================================
SELECT 
    Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND(AVG(`Profit Margin %`), 2) AS Avg_Margin_Pct
FROM superstore
GROUP BY Category
ORDER BY Total_Profit DESC;


-- =========================================================================
-- Q3. Loss-Making Products: Kin Sub-Categories mein company ko nuksan ho raha hai?
-- Purpose: Un products ko pakadne ke liye jahan paisa doob raha hai.
-- =========================================================================
SELECT 
    `Sub-Category`,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY `Sub-Category`
HAVING Total_Profit < 0
ORDER BY Total_Profit ASC;


-- =========================================================================
-- Q4. Discount Impact: Kya zyada discount dene se profit kam ho raha hai?
-- Purpose: Nuksan ki asli wajah (high discount) ko prove karne ke liye.
-- =========================================================================
SELECT 
    Discount,
    COUNT(*) AS Order_Count,
    ROUND(AVG(Profit), 2) AS Avg_Profit,
    ROUND(AVG(`Profit Margin %`), 2) AS Avg_Margin_Pct
FROM superstore
GROUP BY Discount
ORDER BY Discount ASC;


-- =========================================================================
-- Q5. Top Markets: Sabse zyada sales dene wale Top 5 shehar kaunse hain?
-- Purpose: Best performing locations par focus aur stock badhane ke liye.
-- =========================================================================
SELECT 
    City,
    State,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY City, State
ORDER BY Total_Sales DESC
LIMIT 5;