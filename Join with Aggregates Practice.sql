-- Task 1
SELECT
    Customer.CustomerName,
    COUNT(Orders1.OrderID) AS TotalOrders
FROM Customer
INNER JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID
GROUP BY Customer.CustomerName;
-- Task 2
SELECT
    Customer.CustomerName,
    SUM(Orders1.TotalAmount) AS TotalSales
FROM Customer
INNER JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID
GROUP BY Customer.CustomerName;
-- Task 3
SELECT
    Customer.CustomerName,
    AVG(Orders1.TotalAmount) AS AverageOrder
FROM Customer
INNER JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID
GROUP BY Customer.CustomerName;
-- Task 4
SELECT
    Customer.CustomerName,
    MAX(Orders1.TotalAmount) AS LargestOrder
FROM Customer
INNER JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID
GROUP BY Customer.CustomerName;
-- Task 5
SELECT
    Customer.CustomerName,
    MIN(Orders1.TotalAmount) AS SmallestOrder
FROM Customer
INNER JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID
GROUP BY Customer.CustomerName;
-- Task 6
SELECT
    Customer.CustomerName,
    COUNT(Orders1.OrderID) AS TotalOrders,
    SUM(Orders1.TotalAmount) AS TotalSales
FROM Customer
INNER JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID
GROUP BY Customer.CustomerName;
-- Task 7
SELECT
    Customer.CustomerName,
    MIN(Orders1.TotalAmount) AS MinimumOrder,
    MAX(Orders1.TotalAmount) AS MaximumOrder
FROM Customer
INNER JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID
GROUP BY Customer.CustomerName;
-- Task 8 
SELECT
    Customer.CustomerName,
    COUNT(Orders1.OrderID) AS TotalOrders,
    SUM(Orders1.TotalAmount) AS TotalSales,
    AVG(Orders1.TotalAmount) AS AverageOrder,
    MIN(Orders1.TotalAmount) AS MinimumOrder,
    MAX(Orders1.TotalAmount) AS MaximumOrder
FROM Customer
INNER JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID
GROUP BY Customer.CustomerName;






