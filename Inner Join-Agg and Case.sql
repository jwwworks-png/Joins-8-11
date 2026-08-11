-- Task 1 
SELECT
    Customer.CustomerName,
    COUNT(Orders1.OrderID) AS TotalOrders,

    CASE
        WHEN COUNT(Orders1.OrderID) = 1 THEN 'New'
        WHEN COUNT(Orders1.OrderID) = 2 THEN 'Regular'
        ELSE 'Frequent'
    END AS CustomerType

FROM Customer
INNER JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID

GROUP BY Customer.CustomerName;
-- Task 2
SELECT
    Customer.CustomerName,
    SUM(Orders1.TotalAmount) AS TotalSales,

    CASE
        WHEN SUM(Orders1.TotalAmount) < 500 THEN 'Low'
        WHEN SUM(Orders1.TotalAmount) <= 699 THEN 'Medium'
        ELSE 'High'
    END AS SalesLevel

FROM Customer
INNER JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID

GROUP BY Customer.CustomerName;
-- Task 3
SELECT
    Customer.CustomerName,
    AVG(Orders1.TotalAmount) AS AverageOrder,

    CASE
        WHEN AVG(Orders1.TotalAmount) < 200 THEN 'Low'
        WHEN AVG(Orders1.TotalAmount) <= 350 THEN 'Standard'
        ELSE 'Premium'
    END AS CustomerLevel

FROM Customer
INNER JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID

GROUP BY Customer.CustomerName;
-- Task 4
SELECT
    Customer.CustomerName,
    MAX(Orders1.TotalAmount) AS LargestOrder,

    CASE
        WHEN MAX(Orders1.TotalAmount) < 200 THEN 'Small'
        WHEN MAX(Orders1.TotalAmount) <= 399 THEN 'Medium'
        ELSE 'Large'
    END AS OrderSize

FROM Customer
INNER JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID

GROUP BY Customer.CustomerName;
-- Task 5 
SELECT
    Customer.CustomerName,
    MIN(Orders1.TotalAmount) AS SmallestOrder,

    CASE
        WHEN MIN(Orders1.TotalAmount) < 150 THEN 'Very Small'
        WHEN MIN(Orders1.TotalAmount) <= 249 THEN 'Small'
        ELSE 'Large'
    END AS MinimumOrderType

FROM Customer
INNER JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID

GROUP BY Customer.CustomerName;
-- Task 6 
SELECT
    Customer.CustomerName,

    COUNT(Orders1.OrderID) AS TotalOrders,

    SUM(Orders1.TotalAmount) AS TotalSales,

    CASE
        WHEN COUNT(Orders1.OrderID) = 1 THEN 'New Customer'
        WHEN COUNT(Orders1.OrderID) = 2 THEN 'Regular Customer'
        ELSE 'Loyal Customer'
    END AS CustomerStatus

FROM Customer
INNER JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID

GROUP BY Customer.CustomerName;
-- Task 7 
SELECT
    Customer.CustomerName,

    MIN(Orders1.TotalAmount) AS MinimumOrder,

    MAX(Orders1.TotalAmount) AS MaximumOrder,

    CASE
        WHEN MAX(Orders1.TotalAmount) < 300 THEN 'Small Buyer'
        WHEN MAX(Orders1.TotalAmount) <= 399 THEN 'Medium Buyer'
        ELSE 'Large Buyer'
    END AS BuyerType

FROM Customer
INNER JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID

GROUP BY Customer.CustomerName;
-- Task 8
SELECT
    Customer.CustomerID,
    Customer.CustomerName,
    SUM(Orders1.TotalAmount) AS TotalSpent,

    CASE
        WHEN SUM(Orders1.TotalAmount) >= 1000 
            THEN 'Result 1'
        WHEN SUM(Orders1.TotalAmount) >= 500 
            THEN 'Result 2'
        ELSE 'Result 3'
    END AS Classification

FROM Customer

INNER JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID

GROUP BY 
    Customer.CustomerID,
    Customer.CustomerName;
    
    