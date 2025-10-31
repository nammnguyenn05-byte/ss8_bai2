CREATE DATABASE SalesDB;
GO

USE SalesDB;
GO

CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL
);


CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    PromotionID INT
);

CREATE TABLE Promotions (
    PromotionID INT IDENTITY(1,1) PRIMARY KEY,
    PromotionName VARCHAR(100) NOT NULL,
    DiscountPercentage DECIMAL(5,2) NOT NULL
);

CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    OrderDate DATETIME,
    TotalAmount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);


CREATE TABLE OrderDetails (
    OrderDetailID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);


CREATE TABLE Sales (
    SaleID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT,
    SaleDate DATE,
    SaleAmount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);


CREATE INDEX idx_Customer_Email ON Customers(Email);
CREATE INDEX idx_Order_CustomerID ON Orders(CustomerID);
CREATE INDEX idx_Sales_OrderID ON Sales(OrderID);


CREATE PROCEDURE AddNewCustomer
    @inFirstName VARCHAR(50),
    @inLastName VARCHAR(50),
    @inEmail VARCHAR(100)
AS
BEGIN
    INSERT INTO Customers (FirstName, LastName, Email)
    VALUES (@inFirstName, @inLastName, @inEmail);

    PRINT 'Thêm khách hàng mới thành công!';
END;
GO


EXEC AddNewCustomer 
    @inFirstName = 'Nguyen', 
    @inLastName = 'An', 
    @inEmail = 'nguyenan@example.com';
GO


SELECT * FROM Customers;