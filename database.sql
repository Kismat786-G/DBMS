CREATE TABLE RetailSales (
    SaleID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50),
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    SaleDate DATE
);

INSERT INTO RetailSales VALUES
(1, 'Amit Sharma', 'Kathmandu', 'Laptop', 'Electronics', 1, 80000, '2025-01-10'),
(2, 'Amit Sharma', 'Kathmandu', 'Mobile Phone', 'Electronics', 2, 40000, '2025-01-12'),
(3, 'Rina Thapa', 'Pokhara', 'Mobile Phone', 'Electronics', 1, 40000, '2025-01-15'),
(4, 'Suman Karki', 'Kathmandu', 'Office Chair', 'Furniture', 4, 15000, '2025-01-20'),
(5, 'Suman Karki', 'Kathmandu', 'Table', 'Furniture', 1, 20000, '2025-01-22'),
(6, 'Anil Gurung', 'Butwal', 'Laptop', 'Electronics', 2, 80000, '2025-01-25'),
(7, 'Rina Thapa', 'Pokhara', 'Table', 'Furniture', 3, 20000, '2025-01-26');

INSERT INTO RetailSales VALUES
(8,  'Amit Sharma',  'Kathmandu', 'Mouse',        'Electronics', 3, 1200,  '2025-02-01'),
(9,  'Rina Thapa',   'Pokhara',   'Keyboard',     'Electronics', 2, 2500,  '2025-02-02'),
(10, 'Anil Gurung',  'Butwal',    'Office Chair', 'Furniture',   1, 15000, '2025-02-03'),
(11, 'Suman Karki',  'Kathmandu', 'Laptop',       'Electronics', 1, 80000, '2025-02-04'),
(12, 'Bikash Rana',  'Biratnagar','Mobile Phone', 'Electronics', 2, 40000, '2025-02-05'),
(13, 'Bikash Rana',  'Biratnagar','Table',        'Furniture',   1, 20000, '2025-02-06'),
(14, 'Nisha Adhikari','Kathmandu','Keyboard',     'Electronics', 3, 2500,  '2025-02-07'),
(15, 'Nisha Adhikari','Kathmandu','Mouse',        'Electronics', 5, 1200,  '2025-02-07'),
(16, 'Anil Gurung',  'Butwal',    'Table',        'Furniture',   2, 20000, '2025-02-08'),
(17, 'Rina Thapa',   'Pokhara',   'Office Chair', 'Furniture',   2, 15000, '2025-02-09'),
(18, 'Amit Sharma',  'Kathmandu', 'Table',        'Furniture',   1, 20000, '2025-02-10'),
(19, 'Bikash Rana',  'Biratnagar','Laptop',       'Electronics', 1, 80000, '2025-02-11'),
(20, 'Suman Karki',  'Kathmandu', 'Mouse',        'Electronics', 4, 1200,  '2025-02-12');

SELECT * FROM RetailSales 
SELECT city, COUNT(*) AS no_of_records FROM RetailSales GROUP BY City

SELECT CustomerName, ProductName, UnitPrice FROM RetailSales
WHERE UnitPrice > 5000

SELECT category, sum(quantity) total_qty , sum(unitprice) total_sales FROM RetailSales
GROUP by Category
--display total quantity sold for each product name--
SELECT ProductName, sum(Quantity) as total from RetailSales
GROUP BY ProductName

--show total sales amount (quantity*unitprice) for each production
SELECT productname, sum(quantity*unitprice) as Total_sales FROM RetailSales GROUP BY ProductName 

-- find the total num of sales record for each city
SELECT city, count(*) AS totalsales
FROM RetailSales
GROUP by City;

--display the total quantity sold by each customername
SELECT CustomerName, sum(quantity) as totalsold FROM RetailSales
GROUP BY CustomerName

--find the minimum unit price for each category
SELECT category, min(unitprice) AS minimum FROM RetailSales
GROUP by Category

SELECT productname, COUNT(*) AS totalsales
FROM RetailSales
GROUP BY ProductName

-- find customers whose total purchase amount exceed 100,000.
select customername, sum(quantity*unitprice) AS totalspent
FROM RetailSales
GROUP BY CustomerName
HAVING sum(Quantity * UnitPrice)> 100000 ORDER BY totalspent DESC

--show same customer name--
SELECT CustomerName , Count(*) AS Totalcount FROM RetailSales
GROUP by CustomerName
HAVING COUNT(*)>1;

--find the top 3 products based on total sales amount
SELECT TOP 3 CustomerName , SUM (Quantity*UnitPrice) AS TOP3 from RetailSales
GROUP BY CustomerName
ORDER BY 3 DESC

--display customer whose total electonics spending is greater than furniture spending
SELECT top 2 CustomerName ,
SUM(Case WHEN Category='electronics' Then Quantity*UnitPrice Else 0 End) AS electronics,
SUM (Case WHEN Category='Furniture' then Quantity*unitprice Else 0 end) AS furniture
FROM RetailSales
GROUP BY CustomerName

HAVING 
SUM(Case WHEN Category='electronics' Then Quantity*UnitPrice Else 0 End)>
SUM (Case WHEN Category='Furniture' then Quantity*unitprice Else 0 end)
order by 2 desc

--display cities whose highest single sale amount is greater than 80000
SELECT city ,MAX(Quantity*unitprice) AS highest_single_sale_amount
FROM RetailSales GROUP BY city
HAVING MAX(Quantity*unitprice)>80000

--display total quantity sold for each productname in each city.
SELECT ProductName, city, SUM(Quantity) AS TotalQuantity
FROM RetailSales
GROUP by city, productname

--find customer and categories where total spending exceed 50000
SELECT customername, category, sum(Quantity*UnitPrice) AS total_spending
FROM retailsales GROUP BY customername, category
HAVING sum(Quantity*UnitPrice)>50000

--show cities and products sold on more than one different day
SELECT city, ProductName from Retailsales
GROUP BY city, productName
HAVING COUNT(distinct saledate)>1

--Display categories having more than 5 items sold in total. 
SELECT Category, SUM(Quantity) AS TotalItemsSold
FROM RetailSales GROUP BY Category
HAVING SUM(Quantity) > 5;

--Find products that were sold more than 2 times. 
SELECT ProductName FROM RetailSales
GROUP BY ProductName
HAVING COUNT(*) > 2;










