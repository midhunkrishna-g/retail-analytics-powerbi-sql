USE RetailAnalytics;

SELECT Membership, COUNT(*) AS customers FROM Customers GROUP BY Membership;
SELECT State, COUNT(*) AS customers FROM Customers GROUP BY State ORDER BY customers DESC;
SELECT Category, COUNT(*) AS products, ROUND(AVG(SellingPrice),2) AS avg_price FROM Products GROUP BY Category;
SELECT Status, COUNT(*) AS orders FROM Orders GROUP BY Status;
SELECT YEAR(OrderDate) AS yr, COUNT(*) AS orders FROM Orders GROUP BY YEAR(OrderDate);
SELECT Method, COUNT(*) AS payments, ROUND(SUM(Amount),2) AS total_amount FROM Payments GROUP BY Method ORDER BY total_amount DESC;
SELECT StoreID, COUNT(*) AS orders FROM Orders GROUP BY StoreID ORDER BY orders DESC LIMIT 5;

USE RetailAnalytics;

-- 1. Orders with customer name and city
SELECT o.OrderID, c.FirstName, c.City, o.Status
FROM Orders o JOIN Customers c ON o.CustomerID = c.CustomerID
LIMIT 10;

-- 2. Revenue by product category
SELECT p.Category, ROUND(SUM(oi.TotalAmount),2) AS revenue
FROM OrderItems oi JOIN Products p ON oi.ProductID = p.ProductID
GROUP BY p.Category ORDER BY revenue DESC;

-- 3. Top 3 stores by revenue
SELECT s.StoreName, ROUND(SUM(oi.TotalAmount),2) AS revenue
FROM OrderItems oi
JOIN Orders o ON oi.OrderID = o.OrderID
JOIN Stores s ON o.StoreID = s.StoreID
GROUP BY s.StoreName ORDER BY revenue DESC LIMIT 3;

-- 4. Revenue by region
SELECT s.Region, ROUND(SUM(oi.TotalAmount),2) AS revenue
FROM OrderItems oi
JOIN Orders o ON oi.OrderID = o.OrderID
JOIN Stores s ON o.StoreID = s.StoreID
GROUP BY s.Region;

-- 5. Orders by membership
SELECT c.Membership, COUNT(*) AS orders
FROM Orders o JOIN Customers c ON o.CustomerID = c.CustomerID
GROUP BY c.Membership;

-- 6. Returned items by category
SELECT p.Category, COUNT(*) AS returned_items
FROM Returns r
JOIN OrderItems oi ON r.OrderID = oi.OrderID
JOIN Products p ON oi.ProductID = p.ProductID
GROUP BY p.Category ORDER BY returned_items DESC;

-- 7. Customers who never ordered (LEFT JOIN)
SELECT COUNT(*) AS customers_without_orders
FROM Customers c LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;

USE RetailAnalytics;

-- 1. Customer age groups
SELECT
  CASE
    WHEN Age <= 25 THEN 'Young'
    WHEN Age <= 40 THEN 'Adult'
    WHEN Age <= 55 THEN 'Middle-Aged'
    ELSE 'Senior'
  END AS age_group,
  COUNT(*) AS customers
FROM Customers
GROUP BY age_group;

-- 2. Product price tiers
SELECT
  CASE
    WHEN SellingPrice <= 20000 THEN 'Budget'
    WHEN SellingPrice <= 50000 THEN 'Mid-range'
    ELSE 'Premium'
  END AS price_tier,
  COUNT(*) AS products
FROM Products
GROUP BY price_tier;

-- 3. Order item size
SELECT
  CASE
    WHEN TotalAmount <= 50000 THEN 'Small'
    WHEN TotalAmount <= 150000 THEN 'Medium'
    ELSE 'Large'
  END AS item_size,
  COUNT(*) AS items
FROM OrderItems
GROUP BY item_size;

-- 4. Stock level
SELECT
  CASE
    WHEN Stock < 50 THEN 'Low'
    WHEN Stock < 200 THEN 'Medium'
    ELSE 'High'
  END AS stock_level,
  COUNT(*) AS products
FROM Products
GROUP BY stock_level;

-- 5. Payment outcome label
SELECT Method,
  SUM(CASE WHEN Status = 'Paid' THEN 1 ELSE 0 END) AS paid,
  SUM(CASE WHEN Status = 'Failed' THEN 1 ELSE 0 END) AS failed,
  SUM(CASE WHEN Status = 'Pending' THEN 1 ELSE 0 END) AS pending
FROM Payments
GROUP BY Method;

USE RetailAnalytics;

-- 1. Full sales detail (one row per order item)
CREATE OR REPLACE VIEW v_sales_detail AS
SELECT oi.OrderID, o.OrderDate, o.Status AS OrderStatus,
       c.CustomerID, c.Membership, c.State AS CustomerState,
       s.StoreName, s.Region,
       p.ProductName, p.Category, p.Brand,
       oi.Quantity, oi.TotalAmount
FROM OrderItems oi
JOIN Orders o    ON oi.OrderID = o.OrderID
JOIN Customers c ON o.CustomerID = c.CustomerID
JOIN Stores s    ON o.StoreID = s.StoreID
JOIN Products p  ON oi.ProductID = p.ProductID;

-- 2. Revenue by category
CREATE OR REPLACE VIEW v_revenue_by_category AS
SELECT Category, ROUND(SUM(TotalAmount),2) AS revenue
FROM v_sales_detail GROUP BY Category;

-- 3. Store performance
CREATE OR REPLACE VIEW v_store_performance AS
SELECT StoreName, Region,
       COUNT(DISTINCT OrderID) AS orders,
       ROUND(SUM(TotalAmount),2) AS revenue
FROM v_sales_detail GROUP BY StoreName, Region;

-- 4. Monthly sales trend
CREATE OR REPLACE VIEW v_monthly_sales AS
SELECT YEAR(OrderDate) AS yr, MONTH(OrderDate) AS mth,
       COUNT(DISTINCT OrderID) AS orders,
       ROUND(SUM(TotalAmount),2) AS revenue
FROM v_sales_detail GROUP BY YEAR(OrderDate), MONTH(OrderDate);

-- 5. Return reasons
CREATE OR REPLACE VIEW v_return_reasons AS
SELECT Reason, COUNT(*) AS returns_count
FROM Returns GROUP BY Reason;

SELECT COUNT(*) FROM v_sales_detail;
SELECT * FROM v_revenue_by_category ORDER BY revenue DESC;
SELECT * FROM v_store_performance ORDER BY revenue DESC LIMIT 5;
SELECT * FROM v_monthly_sales ORDER BY yr, mth;
SELECT * FROM v_return_reasons ORDER BY returns_count DESC;

USE RetailAnalytics;
SHOW FULL TABLES WHERE Table_type = 'VIEW';

USE RetailAnalytics;

CREATE OR REPLACE VIEW v_monthly_sales AS
SELECT YEAR(OrderDate) AS yr,
       MONTH(OrderDate) AS mth,
       COUNT(DISTINCT OrderID) AS orders,
       ROUND(SUM(TotalAmount),2) AS revenue
FROM v_sales_detail
GROUP BY YEAR(OrderDate), MONTH(OrderDate);

SELECT * FROM v_monthly_sales ORDER BY yr, mth;

SELECT * FROM v_sales_detail;

SELECT * FROM v_revenue_by_category;

SELECT * FROM v_store_performance;
SELECT * FROM v_monthly_sales;	

USE RetailAnalytics;

-- Top 10 customers by orders
SELECT c.CustomerID, c.FirstName, COUNT(*) AS orders
FROM Orders o JOIN Customers c ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerID, c.FirstName
ORDER BY orders DESC, c.CustomerID LIMIT 10;

-- Top selling products (by units)
SELECT p.ProductName, SUM(oi.Quantity) AS units_sold
FROM OrderItems oi JOIN Products p ON oi.ProductID = p.ProductID
GROUP BY p.ProductName ORDER BY units_sold DESC LIMIT 5;

-- Orders by state
SELECT c.State, COUNT(*) AS orders
FROM Orders o JOIN Customers c ON o.CustomerID = c.CustomerID
GROUP BY c.State ORDER BY orders DESC;

-- Most returned products
SELECT p.ProductName, COUNT(*) AS times_returned
FROM Returns r
JOIN OrderItems oi ON r.OrderID = oi.OrderID
JOIN Products p ON oi.ProductID = p.ProductID
GROUP BY p.ProductName ORDER BY times_returned DESC LIMIT 5;

-- Employee performance (revenue handled)
SELECT e.EmployeeID, e.EmployeeName, e.Designation,
       COUNT(DISTINCT o.OrderID) AS orders,
       ROUND(SUM(oi.TotalAmount),2) AS revenue
FROM Employees e
JOIN Orders o ON e.EmployeeID = o.EmployeeID
JOIN OrderItems oi ON o.OrderID = oi.OrderID
GROUP BY e.EmployeeID, e.EmployeeName, e.Designation
ORDER BY revenue DESC LIMIT 5;

-- HAVING: customers with 8 or more orders
SELECT CustomerID, COUNT(*) AS orders
FROM Orders GROUP BY CustomerID
HAVING COUNT(*) >= 8 ORDER BY orders DESC;
SELECT * FROM v_return_reasons;

