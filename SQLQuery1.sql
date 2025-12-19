CREATE DATABASE Market;
CREATE TABLE Products (
Id INT ,
[Name] NVARCHAR (30),
Price DECIMAL(10,2)
);
ALTER TABLE Products ADD  Brand NVARCHAR (30)

INSERT INTO Products (Name, Price, Brand) 


VALUES
('Milk', 1.50, 'Pinar'),
('Bread', 0.80, 'BakuBread'),
('Cheese', 6.40, 'President'),
('Butter', 3.20, 'Anchor'),
('Yogurt', 1.10, 'Danone'),
('Chocolate', 2.75, 'Milka'),
('Juice', 2.30, 'Cappy'),
('Rice', 4.50, 'Basmati'),
('Pasta', 1.90, 'Barilla'),
('Sugar', 2.10, 'Azersugar'),
('Salt', 0.60, 'BizimTarla'),
('Tea', 5.80, 'Ahmad'),
('Coffee', 9.99, 'Nescafe'),
('Oil', 7.40, 'Oleina'),
('Eggs', 3.60, 'GoldenEgg');

UPDATE Products
SET Price =2.20
WHERE Name ='Milk';
UPDATE Products
SET Brand = 'Nestle'
Where Name = 'Coffe';

DELETE FROM Products
WHERE Name = 'Salt';
DELETE FROM Products
Where Price <1;

SELECT *
FROM Products
WHERE Price < (SELECT AVG(Price) FROM Products);

SELECT *
FROM Products
WHERE Price > 10;

SELECT 
    Name + ' - ' + Brand AS ProductInfo
FROM Products
WHERE LEN(Brand) > 5;

CREATE TABLE Employees
(
    Id INT IDENTITY(1,1) 
        PRIMARY KEY 
        NOT NULL,

    Fullname NVARCHAR(255) 
        NOT NULL,

    Age INT 
        NOT NULL
        CHECK (Age >= 0),

    Email NVARCHAR(255) 
        NOT NULL
        UNIQUE,

    Salary DECIMAL(10,2) 
        NOT NULL
        CHECK (Salary BETWEEN 300 AND 2000)
);

INSERT INTO Employees (Fullname, Age, Email, Salary)
VALUES
('Hasan Mammadli', 25, 'hasan@mail.com', 1200.50),
('Ali Aliyev', 30, 'ali@mail.com', 1800.00),
('Veli Veliyev', 22, 'veli@mail.com', 950.75);
SELECT * FROM Employees;
UPDATE Employees
SET Salary = 1500
WHERE Email = 'veli@mail.com';
DELETE FROM Employees
WHERE Age < 23;


