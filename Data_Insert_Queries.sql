-- Data_Insert_Queries.sql

-- Insert data into Users table
-- NOTE: This will require parsing the 'users_data.csv' and handling 'invalid email' entries.
-- Example (pseudo-code, actual implementation will depend on ETL process):
-- INSERT INTO Users (UserID, UserName, Email, Address, Password) VALUES
-- (1, 'User A', 'userA@example.com', '1 Example St', 'password1'),
-- (2, 'User B', 'user1@example.com', '2 Example St', 'password2');

-- Insert data into Products table
-- NOTE: This will require parsing 'products_data.csv' and handling 'free' for Price and 'unknown' for StockQuantity.
-- Example (pseudo-code, actual implementation will depend on ETL process):
-- INSERT INTO Products (ProductID, ProductName, Description, Price, StockQuantity, Category) VALUES
-- (1, 'Contraption A', '', 0.00, 0, NULL),
-- (2, 'Tool B', 'A high-quality tool.', 230.23, 160, 'Apparatus');

-- Insert data into Orders table
-- NOTE: This will require parsing 'orders_data.csv' and handling 'InvalidDate' for OrderDate and missing TotalAmount.
-- Example (pseudo-code, actual implementation will depend on ETL process):
-- INSERT INTO Orders (OrderID, UserID, OrderDate, TotalAmount, Email) VALUES
-- (1001, 8, '2024-08-02 00:00:00', 365.0, 'user8@example.com');

-- Insert data into Payments table
-- NOTE: This will require parsing 'payments_data.xlsx' and handling 'InvalidMethod' for PaymentMethod and missing PaymentDate.
-- Example (pseudo-code, actual implementation will depend on ETL process):
-- INSERT INTO Payments (OrderID, PaymentMethod, PaymentDate, Amount) VALUES
-- (1001, 'Credit Card', '2024-08-02 00:00:00', 753.48);

-- Insert data into Reviews table
-- NOTE: This will require parsing 'reviews_data.xlsx' and handling 'InvalidRating' for Rating.
-- Example (pseudo-code, actual implementation will depend on ETL process):
-- INSERT INTO Reviews (ProductID, UserID, Rating, ReviewText) VALUES
-- (27, 3, 3, 'Great product!');

-- Insert data into CustomerLifetimeValue table
-- NOTE: This will require parsing 'Customer_Lifetime_Value.csv'.
-- Example (pseudo-code, actual implementation will depend on ETL process):
-- INSERT INTO CustomerLifetimeValue (UserName, Email, Address, LifeTimeValue) VALUES
-- ('User E', 'user4@example.com', '5 Example St', 1377.2);

-- Insert data into ProductInventoryReport table
-- NOTE: This will require parsing 'Product_Inventory_Report.csv'.
-- Example (pseudo-code, actual implementation will depend on ETL process):
-- INSERT INTO ProductInventoryReport (Category, Inventory) VALUES
-- ('Apparatus', 122308.67);


