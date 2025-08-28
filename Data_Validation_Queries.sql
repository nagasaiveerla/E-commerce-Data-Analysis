-- Data_Validation_Queries.sql

-- 1. Identify invalid OrderDate entries in Orders table
SELECT OrderID, OrderDate
FROM Orders
WHERE OrderDate LIKE '%InvalidDate%' OR OrderDate IS NULL;

-- 2. Identify missing TotalAmount in Orders table
SELECT OrderID, TotalAmount
FROM Orders
WHERE TotalAmount IS NULL;

-- 3. Identify invalid PaymentMethod entries in Payments table
SELECT PaymentID, PaymentMethod
FROM Payments
WHERE PaymentMethod = 'InvalidMethod' OR PaymentMethod IS NULL;

-- 4. Identify missing PaymentDate in Payments table
SELECT PaymentID, PaymentDate
FROM Payments
WHERE PaymentDate IS NULL;

-- 5. Identify 'free' or negative Price in Products table
SELECT ProductID, Price
FROM Products
WHERE Price = 'free' OR Price < 0 OR Price IS NULL;

-- 6. Identify 'unknown' or negative StockQuantity in Products table
SELECT ProductID, StockQuantity
FROM Products
WHERE StockQuantity = 'unknown' OR StockQuantity < 0 OR StockQuantity IS NULL;

-- 7. Identify invalid Email entries in Users table
SELECT UserID, Email
FROM Users
WHERE Email LIKE '%invalid%' OR Email IS NULL;

-- 8. Identify invalid Rating entries in Reviews table
SELECT ReviewID, Rating
FROM Reviews
WHERE Rating = 'InvalidRating' OR Rating < 1 OR Rating > 5 OR Rating IS NULL;

-- 9. Check for products with missing categories
SELECT ProductID, ProductName
FROM Products
WHERE Category IS NULL OR Category = '';

-- 10. Check for orders with TotalAmount = 0 but not marked as free or similar
SELECT OrderID, TotalAmount
FROM Orders
WHERE TotalAmount = 0 AND TotalAmount IS NOT NULL;


