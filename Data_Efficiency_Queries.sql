-- Data_Efficiency_Queries.sql

-- 1. Indexing for faster lookups on UserID in Orders table
CREATE INDEX idx_orders_userid ON Orders (UserID);

-- 2. Indexing for faster lookups on ProductID in Reviews table
CREATE INDEX idx_reviews_productid ON Reviews (ProductID);

-- 3. Indexing for faster lookups on UserID in Reviews table
CREATE INDEX idx_reviews_userid ON Reviews (UserID);

-- 4. Indexing for faster lookups on OrderID in Payments table
CREATE INDEX idx_payments_orderid ON Payments (OrderID);

-- 5. Indexing for faster lookups on OrderDate in Orders table for time-series analysis
CREATE INDEX idx_orders_orderdate ON Orders (OrderDate);

-- 6. Indexing for faster lookups on Category in Products table
CREATE INDEX idx_products_category ON Products (Category);

-- 7. Indexing for faster lookups on Email in Users and Orders table
CREATE INDEX idx_users_email ON Users (Email);
CREATE INDEX idx_orders_email ON Orders (Email);

-- 8. View for frequently accessed joined data (e.g., Orders with User details)
CREATE VIEW UserOrders AS
SELECT
    o.OrderID,
    o.OrderDate,
    o.TotalAmount,
    u.UserName,
    u.Email AS UserEmail,
    u.Address
FROM Orders o
JOIN Users u ON o.UserID = u.UserID;

-- 9. View for frequently accessed joined data (e.g., Product Reviews with Product details)
CREATE VIEW ProductReviews AS
SELECT
    r.ReviewID,
    r.Rating,
    r.ReviewText,
    p.ProductName,
    p.Category
FROM Reviews r
JOIN Products p ON r.ProductID = p.ProductID;


