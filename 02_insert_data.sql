USE SalesDB;
GO

INSERT INTO Customers (FirstName, LastName, Email, City)
VALUES
('John', 'Doe', 'john@example.com', 'New York'),
('Jane', 'Smith', 'jane@example.com', 'Chicago'),
('Carlos', 'Martinez', 'carlos@example.com', 'Buenos Aires');

INSERT INTO Products (ProductName, Category, UnitPrice, Stock)
VALUES
('Laptop', 'Electronics', 1200, 20),
('Mouse', 'Electronics', 25, 200),
('Desk', 'Furniture', 300, 10);

INSERT INTO Orders (CustomerID, OrderDate)
VALUES (1, GETDATE()), (2, GETDATE()), (3, GETDATE());

INSERT INTO OrdersDetails (OrderID, ProductID, Quantity)
VALUES
(1, 1, 1),  -- John buys 1 Laptop
(1, 2, 2),  -- John buys 2 Mice
(2, 3, 1),  -- Jane buys 1 Desk
(3, 1, 2);  -- Carlos buys 2 Laptops
