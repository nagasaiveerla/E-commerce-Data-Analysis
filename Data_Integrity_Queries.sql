-- Data_Integrity_Queries.sql

-- 1. Check for duplicate UserIDs in the Users table
SELECT UserID, COUNT(UserID)
FROM Users
GROUP BY UserID
HAVING COUNT(UserID) > 1;

-- 2. Check for duplicate ProductIDs in the Products table
SELECT ProductID, COUNT(ProductID)
FROM Products
GROUP BY ProductID
HAVING COUNT(ProductID) > 1;

-- 3. Check for duplicate OrderIDs in the Orders table
SELECT OrderID, COUNT(OrderID)
FROM Orders
GROUP BY OrderID
HAVING COUNT(OrderID) > 1;

-- 4. Check for orphaned records in Orders (UserID not in Users)
SELECT DISTINCT UserID
FROM Orders
WHERE UserID NOT IN (SELECT UserID FROM Users);

-- 5. Check for orphaned records in Reviews (ProductID not in Products)
SELECT DISTINCT ProductID
FROM Reviews
WHERE ProductID NOT IN (SELECT ProductID FROM Products);

-- 6. Check for orphaned records in Reviews (UserID not in Users)
SELECT DISTINCT UserID
FROM Reviews
WHERE UserID NOT IN (SELECT UserID FROM Users);

-- 7. Check for orphaned records in Payments (OrderID not in Orders)
SELECT DISTINCT OrderID
FROM Payments
WHERE OrderID NOT IN (SELECT OrderID FROM Orders);

-- 8. Check for inconsistencies between Orders.Email and Users.Email
SELECT o.OrderID, o.Email AS OrderEmail, u.Email AS UserEmail
FROM Orders o
JOIN Users u ON o.UserID = u.UserID
WHERE o.Email != u.Email;

-- 9. Check for negative TotalAmount in Orders
SELECT OrderID, TotalAmount
FROM Orders
WHERE TotalAmount < 0;

-- 10. Check for negative StockQuantity in Products
SELECT ProductID, StockQuantity
FROM Products
WHERE StockQuantity < 0;


