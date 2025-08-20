USE OnlineStore;
CREATE TABLE Customers (
CustomerID INT PRIMARY KEY,
FullName VARCHAR(100) NOT NULL,
Email VARCHAR(100) NOT NULL UNIQUE,
Phone VARCHAR(15) NULL,
Address VARCHAR(255) NULL,
City VARCHAR(50) NULL,
Country VARCHAR(50) NULL,
State VARCHAR(50)NULL
);
CREATE TABLE Products (
ProductID INT PRIMARY KEY,
ProductName VARCHAR(100) NOT NULL,
Price DECIMAL (10,2) NOT NULL,
Category VARCHAR(50) NOT NULL,
Stock INT NOT NULL,
Description TEXT
);
DROP TABLE Customers;
DROP TABLE Products;
CREATE TABLE Customers (
CustomerID INT PRIMARY KEY,
FullName VARCHAR(100) NOT NULL,
Email VARCHAR(100) NOT NULL UNIQUE,
Phone VARCHAR(15) NULL,
Address VARCHAR(255) NULL,
City VARCHAR(50) NULL,
Country VARCHAR(50) NULL,
State VARCHAR(50) NULL
);
CREATE TABLE Products (
ProductID INT PRIMARY KEY,
ProductName VARCHAR(50) NOT NULL,
Price DECIMAL(10,2) NOT NULL,
Category VARCHAR(50) NOT NULL,
Stock INT NOT NULL,
Description TEXT
);
CREATE TABLE Orders (
OrderID INT PRIMARY KEY,
CustomerID INT NOT NULL,
OrderDate DATE NOT NULL,
Totalamount DECIMAL(10,2) NOT NULL,
Status  VARCHAR(50) NOT NULL,
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
DROP TABLE Orders;

CREATE TABLE OrderItems (
OrderItemID INT PRIMARY KEY,
OrderID INT NOT NULL,
ProductID INT NOT NULL,
Quantity INT NOT NULL,
Price DECIMAL(10,2) NOT NULL,
FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);
CREATE TABLE Payments (
PaymentID INT PRIMARY KEY,
OrderID INT NOT NULL,
PaymentDate DATE NOT NULL,
Amount DECIMAL(10,2) NOT NULL,
Method VARCHAR(50) NOT NULL,
FOREIGN KEY (OrderID) REFERENCES Orders(OrderID) 
);
INSERT INTO Customers 
(Phone, Address, City, State, Country)
VALUES
('9423657810', 'Patel Road', 'Ludhiana', 'Punjab', 'India');
UPDATE Customers
SET Phone = '8741259603'
WHERE CustomerID = 5;
INSERT INTO Products
(ProductID, ProductName, Price, Category, Stock, Description)
VALUES
(110, 'Mixer Juicer', 10000.00 , 'Electronics' , 15 ,
'A versatile kitchen appliance designed to make cooking easier and faster. This mixer juicer comes with multiple jars and sharp
stainless-steel blades for grinding, blending, and juicing with ease. Perfect for preparing smoothies, juices, chutneys, spices, and
batter, it ensures consistent performance with its powerful motor. Cpmpact, durable, and easy to clean, it is an essential
tool for every modern kitchen.');

SELECT * FROM Products

INSERT INTO Orders
(OrderID, CustomerID, OrderDate, Totalamount, Status)
VALUES
(1010,108,'2025-07-02', 4999.00 , 'Cancelled');

UPDATE Orders
SET Totalamount= '7999.00' WHERE CustomerID= 108 ;

SELECT * FROM Orders

SELECT * FROM OrderItems

INSERT INTO OrderItems
(OrderItemID,OrderID, ProductID, Quantity, Price)
VALUES
(109,1010, 109, 1, 7999.00);
UPDATE OrderItems
SET Quantity= 1 WHERE ProductID= 108 ;

DELETE FROM OrderItems WHERE OrderItemID = 104;
UPDATE OrderItems
SET OrderID= '1002' WHERE OrderItemID= 101;

SELECT * FROM OrderItems ORDER BY OrderID ASC;
SELECT * FROM OrderItems ORDER BY 


SELECT * FROM Payments
INSERT INTO Payments
(PaymentID, OrderID, PaymentDate, Amount, Method)
VALUES
(1120, 1010, '2025-07-02',7999.00, 'Cash On Delivery');

SELECT * FROM Orders
SELECT * FROM Customers

SELECT * FROM Payments