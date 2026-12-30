create database retail_sales_project;
use retail_sales_project;
CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(50),
    City VARCHAR(50),
    Region VARCHAR(20)
);
CREATE TABLE Sales (
    Order_ID INT PRIMARY KEY,
    Order_Date DATE,
    Customer_ID INT,
    Salesperson VARCHAR(50),
    Product VARCHAR(50),
    Category VARCHAR(50),
    Units INT,
    Unit_Price DECIMAL(10,2),
    Profit DECIMAL(10,2),
    FOREIGN KEY (Customer_ID)
        REFERENCES Customers(Customer_ID)
);
INSERT INTO Customers VALUES
(101,'Rahul','Delhi','North'),
(102,'Aman','Mumbai','West'),
(103,'Neha','Delhi','North'),
(104,'Riya','Bangalore','South'),
(105,'Karan','Jaipur','North'),
(106,'Mohit','Kolkata','East'),
(107,'Pooja','Chennai','South'),
(108,'Ravi','Ahmedabad','West');
INSERT INTO Sales VALUES
(1001,'2025-01-05',101,'Amit','Laptop','Electronics',2,50000,10000),
(1002,'2025-01-10',102,'Rahul','Chair','Furniture',5,3000,2500),
(1003,'2025-01-15',103,'Neha','Mobile','Electronics',4,20000,12000),
(1004,'2025-02-03',104,'Amit','Table','Furniture',3,6000,3000),
(1005,'2025-02-08',105,'Rohit','Shirt','Clothing',10,1000,3000),
(1006,'2025-02-15',106,'Rahul','Laptop','Electronics',1,50000,5000),
(1007,'2025-03-02',107,'Neha','Shoes','Clothing',8,2000,4000),
(1008,'2025-03-10',108,'Rohit','Mobile','Electronics',3,20000,9000),
(1009,'2025-03-18',101,'Amit','Table','Furniture',4,6000,4000),
(1010,'2025-04-05',102,'Rahul','Shirt','Clothing',12,1000,3500),
(1011,'2025-04-12',103,'Neha','Laptop','Electronics',2,50000,12000),
(1012,'2025-04-20',104,'Rohit','Chair','Furniture',6,3000,3000),
(1013,'2025-05-04',105,'Amit','Mobile','Electronics',5,20000,15000),
(1014,'2025-05-10',106,'Rahul','Shoes','Clothing',10,2000,5000),
(1015,'2025-05-22',107,'Neha','Table','Furniture',5,6000,5000),
(1016,'2025-06-03',108,'Rohit','Laptop','Electronics',3,50000,18000),
(1017,'2025-06-10',101,'Amit','Chair','Furniture',8,3000,4000),
(1018,'2025-06-18',102,'Rahul','Mobile','Electronics',6,20000,18000),
(1019,'2025-06-22',103,'Neha','Shirt','Clothing',15,1000,4500),
(1020,'2025-06-28',104,'Rohit','Laptop','Electronics',2,50000,10000);

select * from customers ;
select * from sales ;

select count(*) as total_orders
from sales;

select * 
from sales 
where customer_id is null
or product is null
or units is null 
or unit_price is null 
or profit is null ;

select 
sum(units*unit_price) as total_sales 
from sales ;

select 
sum(profit) as total_profit 
from sales;

select 
sum(units) as total_units
from sales;

select 
count(*) as total_orders,
sum(units) as total_units,
sum(units*unit_price) as total_sales,
sum(profit) as total_profit,
round(avg(units* unit_price),2) as average_order_value
from sales;

SELECT
    c.Region,
    SUM(s.Units * s.Unit_Price) AS Total_Sales
FROM Sales s
JOIN Customers c
ON s.Customer_ID = c.Customer_ID
GROUP BY c.Region
ORDER BY Total_Sales DESC;

select * from customers ;

select 
c.city,
sum(s.units * s.unit_price)as total_sales
from sales s
join customers c
on s.customer_id = c.customer_id
group by c.city
order by total_sales desc;

select 
category,
sum(units * unit_price) as total_sales,
sum(profit) as total_profit
from sales
group by category 
order by total_sales desc ;

select 
product,
sum(units) as total_units,
sum(units* unit_price) as total_sales,
sum(profit) as total_profit
from sales
group by product
order by total_sales desc;

select * from sales;
select * from customers ;

select 
product,
sum(units * unit_price)  as total_sales
from sales
group by product
order by total_sales desc
limit 5 ;

select 
month(order_date) as month_no,
monthname(order_date) as month_name,
sum(units*unit_price) as total_sales,
sum(profit) as total_profit
from sales
group by 
month(order_date),
monthname(order_date)
order by month_no;

show databases;
use retail_sales_project;

select 
salesperson,
count(*) as total_orders,
sum(units*unit_price) as total_sales,
sum(profit) as total_profit
from sales
group by salesperson
order by total_sales desc;

SELECT
    Category,
    SUM(Units * Unit_Price) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(
        SUM(Profit) /
        NULLIF(SUM(Units * Unit_Price),0) * 100,
        2
    ) AS Profit_Margin
FROM Sales
GROUP BY Category
ORDER BY Profit_Margin DESC;

 SELECT
    Category,
    SUM(Units * Unit_Price) AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(
        SUM(Profit) /
        NULLIF(SUM(Units * Unit_Price),0) * 100,
        2
    ) AS Profit_Margin
FROM Sales
GROUP BY Category
ORDER BY Profit_Margin DESC;

select 
order_id,
product,
units*unit_price as sales,
case
when units* unit_price >=50000 then 'high'
when units*unit_price >=20000 then 'medium'
else'low'
end as sales_category
from sales;

SELECT
    Order_ID,
    Product,
    Units * Unit_Price AS Sales
FROM Sales
WHERE Units * Unit_Price >
(
    SELECT AVG(Units * Unit_Price)
    FROM Sales
);

with product_sales as 
( 
select 
product,
sum(units*unit_price) as total_sales
from sales
group by product 
)
select * 
from product_sales
where total_sales > 50000;

WITH Product_Sales AS
(
    SELECT
        Product,
        SUM(Units * Unit_Price) AS Total_Sales
    FROM Sales
    GROUP BY Product
)
SELECT
    Product,
    Total_Sales,
    RANK() OVER(
        ORDER BY Total_Sales DESC
    ) AS Sales_Rank
FROM Product_Sales;

select 
order_id,
product,
profit,
row_number() over(
order by profit desc
)  as row_num
from sales;

WITH Product_Sales AS
(
    SELECT
        Product,
        SUM(Units * Unit_Price) AS Total_Sales
    FROM Sales
    GROUP BY Product
)
SELECT
    Product,
    Total_Sales,
    RANK() OVER(
        ORDER BY Total_Sales DESC
    ) AS Sales_Rank
FROM Product_Sales;

WITH Monthly_Sales AS
(
    SELECT
        MONTH(Order_Date) AS Month_No,
        SUM(Units * Unit_Price) AS Total_Sales
    FROM Sales
    GROUP BY MONTH(Order_Date)
)
SELECT
    Month_No,
    Total_Sales,
    LAG(Total_Sales) OVER(
        ORDER BY Month_No
    ) AS Previous_Month_Sales
FROM Monthly_Sales;

CREATE VIEW Product_Analysis AS
SELECT
    Product,
    SUM(Units) AS Total_Units,
    SUM(Units * Unit_Price) AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM Sales
GROUP BY Product;

select * from product_analysis;

USE Retail_Sales_Project;


SELECT
    SUM(units * unit_price) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(*) AS total_orders,
    AVG(units * unit_price) AS average_order_value,
    ROUND(
        SUM(profit) / SUM(units * unit_price) * 100,
        2
    ) AS profit_margin
FROM sales;

SELECT
    'Total Revenue' AS metric,
    SUM(units * unit_price) AS value
FROM sales

UNION ALL

SELECT
    'Total Profit',
    SUM(profit)
FROM sales

UNION ALL

SELECT
    'Total Orders',
    COUNT(*)
FROM sales

UNION ALL

SELECT
    'Average Order Value',
    AVG(units * unit_price)
FROM sales;

