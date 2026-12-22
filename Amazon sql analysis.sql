USE Amazon
select * from Customers
select * from Orders
select * from Products
select * from Region

-- 1. View all records
SELECT *
FROM Orders;


-- 2. Check total number of order lines
SELECT COUNT(*) AS Total_Order_Lines
FROM Orders;


-- 3. Calculate total sales and profit
SELECT
    SUM(NetSalesINR) AS Total_Revenue,
    SUM(ProfitINR) AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM Orders;


-- 4. Calculate overall return rate
SELECT
    COUNT(*) AS Total_Order_Lines,
    SUM(ReturnFlag) AS Returned_Order_Lines,
    CAST(
        SUM(ReturnFlag) * 100.0 / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Return_Rate_Percentage
FROM Orders;


-- 5. Category-wise sales analysis
SELECT
    P.Category,
    SUM(O.NetSalesINR) AS Total_Sales,
    SUM(O.ProfitINR) AS Total_Profit,
    SUM(O.Quantity) AS Total_Quantity
FROM Orders O
JOIN Products P
    ON O.ProductID = P.ProductID
GROUP BY P.Category
ORDER BY Total_Sales DESC;


-- 6. Top 10 best-selling products
SELECT TOP 10
    P.ProductName,
    SUM(O.Quantity) AS Total_Units_Sold,
    SUM(O.NetSalesINR) AS Total_Revenue
FROM Orders O
JOIN Products P
    ON O.ProductID = P.ProductID
GROUP BY P.ProductName
ORDER BY Total_Units_Sold DESC;


-- 7. Monthly sales analysis
SELECT
    YEAR(OrderDate) AS Sales_Year,
    MONTH(OrderDate) AS Sales_Month,
    SUM(NetSalesINR) AS Monthly_Revenue
FROM Orders
GROUP BY
    YEAR(OrderDate),
    MONTH(OrderDate)
ORDER BY
    Sales_Year,
    Sales_Month;


-- 8. Region-wise sales performance
SELECT
    R.State,
    R.Zone,
    SUM(O.NetSalesINR) AS Total_Sales,
    SUM(O.ProfitINR) AS Total_Profit
FROM Orders O
JOIN Region R
    ON O.RegionID = R.RegionID
GROUP BY R.State, R.Zone
ORDER BY Total_Sales DESC;


-- 9. Customer segment analysis
SELECT
    C.CustomerSegment,
    COUNT(DISTINCT O.OrderID) AS Total_Orders,
    SUM(O.NetSalesINR) AS Total_Revenue
FROM Orders O
JOIN Customers C
    ON O.CustomerID = C.CustomerID
GROUP BY C.CustomerSegment
ORDER BY Total_Revenue DESC;


-- 10. Return rate by product category
SELECT
    P.Category,
    COUNT(*) AS Total_Order_Lines,
     
    SUM(CAST(ReturnFlag AS INT)) AS Returned_Lines,
    CAST(
        SUM(CAST(ReturnFlag AS INT)) * 100.0
        / NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Return_Rate_Percentage
FROM Orders O
JOIN Products P
    ON O.ProductID = P.ProductID
GROUP BY P.Category;
 


-- 11. Order status analysis
SELECT
    OrderStatus,
    COUNT(*) AS Total_Order_Lines
FROM Orders
GROUP BY OrderStatus
ORDER BY Total_Order_Lines DESC;


-- 12. Profit by product
SELECT
    P.ProductName,
    SUM(O.NetSalesINR) AS Total_Revenue,
    SUM(O.ProfitINR) AS Total_Profit
FROM Orders O
JOIN Products P
    ON O.ProductID = P.ProductID
GROUP BY P.ProductName
ORDER BY Total_Profit DESC;


-- 13. Find the top 5 customers by revenue
SELECT TOP 5
    C.CustomerID,
    C.CustomerSegment,
    SUM(O.NetSalesINR) AS Total_Revenue
FROM Orders O
JOIN Customers C
    ON O.CustomerID = C.CustomerID
GROUP BY
    C.CustomerID,
    C.CustomerSegment
ORDER BY Total_Revenue DESC;


-- 14. Discount analysis
SELECT
    DiscountPct,
    COUNT(*) AS Total_Order_Lines,
    SUM(NetSalesINR) AS Total_Revenue,
    SUM(ProfitINR) AS Total_Profit
FROM Orders
GROUP BY DiscountPct
ORDER BY DiscountPct;


-- 15. Delivered, returned and cancelled order analysis
SELECT
    SUM(CAST(DeliveredFlag AS INT)) AS Delivered_Lines,
    SUM(CAST(ReturnFlag AS INT)) AS Returned_Lines,
    SUM(CAST(CancelledFlag AS INT)) AS Cancelled_Lines
FROM Orders;

 
 