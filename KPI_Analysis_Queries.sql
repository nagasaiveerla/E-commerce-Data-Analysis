-- KPI_Analysis_Queries.sql

-- 1. Total Revenue Over Time
SELECT
    strftime('%Y-%m', OrderDate) AS sales_month,
    SUM(TotalAmount) AS total_revenue
FROM Orders
WHERE OrderDate IS NOT NULL
GROUP BY sales_month
ORDER BY sales_month;

-- 2. Number of Orders Over Time
SELECT
    strftime('%Y-%m', OrderDate) AS order_month,
    COUNT(OrderID) AS total_orders
FROM Orders
WHERE OrderDate IS NOT NULL
GROUP BY order_month
ORDER BY order_month;

-- 3. Average Order Value (AOV)
SELECT
    AVG(TotalAmount) AS average_order_value
FROM Orders
WHERE TotalAmount IS NOT NULL;

-- 4. Top 10 Products by Revenue
SELECT
    p.ProductName,
    SUM(o.TotalAmount) AS product_revenue
FROM Orders o
JOIN Products p ON o.ProductID = p.ProductID -- Assuming a link between orders and products, if not, this query needs adjustment based on actual schema
GROUP BY p.ProductName
ORDER BY product_revenue DESC
LIMIT 10;

-- 5. Top 10 Customers by Total Spending
SELECT
    u.UserName,
    SUM(o.TotalAmount) AS total_spending
FROM Orders o
JOIN Users u ON o.UserID = u.UserID
GROUP BY u.UserName
ORDER BY total_spending DESC
LIMIT 10;

-- 6. Product Category Performance (Revenue)
SELECT
    p.Category,
    SUM(o.TotalAmount) AS category_revenue
FROM Orders o
JOIN Products p ON o.ProductID = p.ProductID -- Assuming a link between orders and products
GROUP BY p.Category
ORDER BY category_revenue DESC;

-- 7. Average Rating per Product
SELECT
    p.ProductName,
    AVG(r.Rating) AS average_rating
FROM Reviews r
JOIN Products p ON r.ProductID = p.ProductID
WHERE r.Rating IS NOT NULL
GROUP BY p.ProductName
ORDER BY average_rating DESC;

-- 8. Customer Lifetime Value (from provided data)
SELECT
    UserName,
    Email,
    LifeTimeValue
FROM CustomerLifetimeValue
ORDER BY LifeTimeValue DESC;

-- 9. Inventory Levels by Category
SELECT
    Category,
    Inventory
FROM ProductInventoryReport
ORDER BY Inventory DESC;

-- 10. Payment Method Distribution
SELECT
    PaymentMethod,
    COUNT(PaymentID) AS number_of_payments,
    SUM(Amount) AS total_amount_paid
FROM Payments
WHERE PaymentMethod IS NOT NULL AND PaymentMethod != 'InvalidMethod'
GROUP BY PaymentMethod
ORDER BY total_amount_paid DESC;


