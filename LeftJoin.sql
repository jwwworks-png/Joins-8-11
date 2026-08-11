-- Exercise 1 --
USE SalesTraining;

SELECT
    Customer.CustomerName,
    Orders1.OrderID,
    Orders1.OrderDate
FROM Customer
LEFT JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID;
-- Exercise 2 --
SELECT
    Customer.CustomerName,
    Customer.City,
    Orders1.OrderID,
    Orders1.TotalAmount
FROM Customer
LEFT JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID;
    -- Exercise 3 --
SELECT
    Customer.CustomerName,
    Customer.City,
    Orders1.OrderID,
    Orders1.OrderDate
FROM Customer
LEFT JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID
WHERE Customer.City = 'Dallas';
-- Exercise 4 --
SELECT
    Customer.CustomerID,
    Customer.CustomerName,
    Customer.City,
    Orders1.OrderID
FROM Customer
LEFT JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID
WHERE Orders1.OrderID IS NULL;
-- Exercise 5 --
SELECT
    Customer.CustomerName,
    Orders1.OrderID,
    Orders1.TotalAmount
FROM Customer
LEFT JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID
    AND Orders1.TotalAmount > 300;
-- Exercise 6 --
SELECT
    Customer.CustomerName,
    Customer.State,
    Orders1.OrderID,
    Orders1.OrderDate,
    Orders1.TotalAmount
FROM Customer
LEFT JOIN Orders1
    ON Customer.CustomerID = Orders1.CustomerID
ORDER BY
    Customer.CustomerName,
    Orders1.OrderDate;




