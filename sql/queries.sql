1. Total Sales
SELECT
    SUM(FinalAmount) AS TotalSales
FROM Orders;


2. Total Orders
SELECT
    COUNT(OrderID) AS TotalOrders
FROM Orders;


3. Total Customers
SELECT
    COUNT(DISTINCT CustomerID) AS TotalCustomers
FROM Orders;

or

SELECT
    COUNT(CustomerID) AS TotalCustomers
FROM Customers;


4. Average Sales
SELECT
    AVG(FinalAmount) AS AverageSales
FROM Orders;


5. Payment Mode Share (%)
SELECT
    PaymentMode,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER(),
        2
    ) AS SharePercentage
FROM Orders
GROUP BY PaymentMode
ORDER BY SharePercentage DESC;


6. Orders by Order Status
SELECT
    OrderStatus,
    COUNT(*) AS TotalOrders,
    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER(),
        2
    ) AS Percentage
FROM Orders
GROUP BY OrderStatus;


7. Sales by Category
SELECT
    Category,
    SUM(FinalAmount) AS TotalSales
FROM Orders
GROUP BY Category
ORDER BY TotalSales DESC;


8. Sales by City
SELECT
    City,
    SUM(FinalAmount) AS TotalSales
FROM Orders
GROUP BY City
ORDER BY TotalSales DESC;


9. Sales by State
SELECT
    State,
    SUM(FinalAmount) AS TotalSales
FROM Orders
GROUP BY State
ORDER BY TotalSales DESC;


10. Monthly Sales Trend
SELECT
    YEAR(OrderDate) AS SalesYear,
    MONTH(OrderDate) AS SalesMonth,
    SUM(FinalAmount) AS TotalSales
FROM Orders
GROUP BY
    YEAR(OrderDate),
    MONTH(OrderDate)
ORDER BY
    SalesYear,
    SalesMonth;


11. Top 10 Customers
SELECT TOP 10
    CustomerID,
    CustomerName,
    SUM(FinalAmount) AS TotalSales
FROM Orders
GROUP BY
    CustomerID,
    CustomerName
ORDER BY TotalSales DESC;


12. Top 10 Products
SELECT TOP 10
    ProductID,
    ProductName,
    SUM(FinalAmount) AS TotalSales
FROM Orders
GROUP BY
    ProductID,
    ProductName
ORDER BY TotalSales DESC;


13. Total Discount Given
SELECT
    SUM(
        SalesAmount - FinalAmount
    ) AS TotalDiscount
FROM Orders;


14. Category-wise Orders
SELECT
    Category,
    COUNT(OrderID) AS TotalOrders
FROM Orders
GROUP BY Category
ORDER BY TotalOrders DESC;


15. Customer Gender Distribution
SELECT
    Gender,
    COUNT(*) AS TotalCustomers
FROM Customers
GROUP BY Gender;


16. Customer Age Group Analysis
SELECT
    CASE
        WHEN Age < 20 THEN 'Below 20'
        WHEN Age BETWEEN 20 AND 29 THEN '20-29'
        WHEN Age BETWEEN 30 AND 39 THEN '30-39'
        WHEN Age BETWEEN 40 AND 49 THEN '40-49'
        ELSE '50+'
    END AS AgeGroup,
    COUNT(*) AS TotalCustomers
FROM Customers
GROUP BY
    CASE
        WHEN Age < 20 THEN 'Below 20'
        WHEN Age BETWEEN 20 AND 29 THEN '20-29'
        WHEN Age BETWEEN 30 AND 39 THEN '30-39'
        WHEN Age BETWEEN 40 AND 49 THEN '40-49'
        ELSE '50+'
    END
ORDER BY AgeGroup;


17. Dashboard KPI Query (Single Query)
SELECT
    SUM(FinalAmount) AS TotalSales,
    COUNT(OrderID) AS TotalOrders,
    COUNT(DISTINCT CustomerID) AS TotalCustomers,
    AVG(FinalAmount) AS AverageSales,
    SUM(SalesAmount - FinalAmount) AS TotalDiscount
FROM Orders;


18. Profit Query (If Profit = 20% of Sales)
SELECT
    SUM(FinalAmount * 0.20) AS TotalProfit
FROM Orders;


SELECT
    SUM((UnitPrice - CostPrice) * Quantity) AS TotalProfit
FROM Orders;