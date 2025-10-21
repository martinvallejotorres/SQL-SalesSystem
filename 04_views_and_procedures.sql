-- Vista de resumen de ventas
CREATE VIEW vw_SalesSummary AS
SELECT 
    c.FirstName + ' ' + c.LastName AS CustomerName,
    SUM(od.Quantity * p.UnitPrice) AS TotalSpent
FROM Customers c
JOIN Orders o ON c.CustomerID = o.CustomerID
JOIN OrdersDetails od ON o.OrderID = od.OrderID
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY c.FirstName, c.LastName;
GO

-- Procedimiento para insertar una orden
CREATE PROCEDURE usp_AddOrder
    @CustomerID INT,
    @ProductID INT,
    @Quantity INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @OrderID INT;

    INSERT INTO Orders (CustomerID) VALUES (@CustomerID);
    SET @OrderID = SCOPE_IDENTITY();

    INSERT INTO OrdersDetails (OrderID, ProductID, Quantity)
    VALUES (@OrderID, @ProductID, @Quantity);
END;
GO
