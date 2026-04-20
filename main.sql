CREATE TABLE Customers (
  CustomerID int,
  CustomerName varchar(255),
  BirthDate date
);

CREATE TABLE Orders (
  OrderID int,
  CustomerID int,
  OrderDate date
);

INSERT INTO Customers (CustomerID, CustomerName, BirthDate)
VALUES
(1, 'John Doe', '1990-01-01'),
(2, 'Jane Doe', '1995-06-01'),
(3, 'Bob Smith', '1980-03-01');

INSERT INTO Orders (OrderID, CustomerID, OrderDate)
VALUES
(1, 1, '2020-01-01'),
(2, 1, '2020-06-01'),
(3, 2, '2020-03-01'),
(4, 3, '2020-09-01'),
(5, 1, '2021-01-01');

SELECT 
  C.CustomerName, 
  O.OrderID, 
  O.OrderDate, 
  C.BirthDate,
  TIMESTAMPDIFF(YEAR, C.BirthDate, O.OrderDate) AS AgeAtOrder,
  TIMESTAMPDIFF(DAY, C.BirthDate, O.OrderDate) AS DaysSinceBirth
FROM 
  Customers C
JOIN 
  Orders O ON C.CustomerID = O.CustomerID
WHERE 
  O.OrderDate > C.BirthDate + INTERVAL 18 YEAR
ORDER BY 
  C.CustomerName, 
  O.OrderDate;

SELECT 
  C.CustomerName, 
  AVG(TIMESTAMPDIFF(YEAR, C.BirthDate, O.OrderDate)) AS AverageAgeAtOrder
FROM 
  Customers C
JOIN 
  Orders O ON C.CustomerID = O.CustomerID
WHERE 
  O.OrderDate > C.BirthDate + INTERVAL 18 YEAR
GROUP BY 
  C.CustomerName
ORDER BY 
  C.CustomerName;

SELECT 
  C.CustomerName, 
  MAX(O.OrderDate) AS LatestOrderDate,
  MIN(O.OrderDate) AS EarliestOrderDate,
  MAX(TIMESTAMPDIFF(YEAR, C.BirthDate, O.OrderDate)) AS OldestAgeAtOrder,
  MIN(TIMESTAMPDIFF(YEAR, C.BirthDate, O.OrderDate)) AS YoungestAgeAtOrder
FROM 
  Customers C
JOIN 
  Orders O ON C.CustomerID = O.CustomerID
WHERE 
  O.OrderDate > C.BirthDate + INTERVAL 18 YEAR
GROUP BY 
  C.CustomerName
ORDER BY 
  C.CustomerName;

SELECT 
  C.CustomerName, 
  COUNT(O.OrderID) AS TotalOrders
FROM 
  Customers C
JOIN 
  Orders O ON C.CustomerID = O.CustomerID
WHERE 
  O.OrderDate > C.BirthDate + INTERVAL 18 YEAR
GROUP BY 
  C.CustomerName
ORDER BY 
  C.CustomerName;