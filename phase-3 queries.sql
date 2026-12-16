USE RetailAnalytics;

SELECT * FROM Customers LIMIT 10;
SELECT * FROM Products LIMIT 10;
SELECT * FROM Stores;
SELECT CustomerID, FirstName, City, Membership FROM Customers LIMIT 10;
SELECT ProductName, Category, SellingPrice FROM Products LIMIT 10;

USE RetailAnalytics;

SELECT * FROM Customers WHERE Membership = 'Gold';
SELECT * FROM Customers WHERE State = 'Kerala' AND Age > 30;
SELECT * FROM Products WHERE Category = 'Laptop';
SELECT * FROM Products WHERE SellingPrice > 50000;
SELECT * FROM Orders WHERE Status = 'Delivered' AND YEAR(OrderDate) = 2024;

SELECT ProductName, SellingPrice FROM Products ORDER BY SellingPrice DESC LIMIT 10;
SELECT CustomerID, FirstName, Age FROM Customers ORDER BY Age ASC LIMIT 5;
SELECT OrderID, ProductID, TotalAmount FROM OrderItems ORDER BY TotalAmount DESC LIMIT 5;
SELECT * FROM Orders ORDER BY OrderDate DESC LIMIT 10;

SELECT COUNT(*) AS total_orders FROM Orders;
SELECT COUNT(*) AS total_customers FROM Customers;
SELECT SUM(TotalAmount) AS total_revenue FROM OrderItems;
SELECT AVG(TotalAmount) AS avg_item_value FROM OrderItems;
SELECT MIN(TotalAmount) AS min_item, MAX(TotalAmount) AS max_item FROM OrderItems;
SELECT SUM(Quantity) AS units_sold FROM OrderItems;
SELECT AVG(SellingPrice) AS avg_product_price FROM Products;
SELECT AVG(Age) AS avg_customer_age FROM Customers;

SELECT AVG(order_total) AS avg_order_value
FROM (SELECT OrderID, SUM(TotalAmount) AS order_total FROM OrderItems GROUP BY OrderID) t;