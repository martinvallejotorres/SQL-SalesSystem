-- Total de ventas por cliente
SELECT 
    c.FirstName + ' ' + c.LastName AS CustomerName,
    SUM(od.Quantity * p.UnitPrice) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrdersDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY c.FirstName, c.LastName
ORDER BY TotalSpent DESC;

-- Productos más vendidos
SELECT TOP 5 
    p.ProductName,
    SUM(od.Quantity) AS TotalSold
FROM OrdersDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY TotalSold DESC;

-- Clientes sin pedidos
SELECT c.FirstName, c.LastName
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;
