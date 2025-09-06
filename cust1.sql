show databases;
use college;

-- 1. Customers Table
create table cust1 (cust_id int primary key, cust_name varchar(20), city varchar(20), join_date date);

insert into cust1 values('C001','Alice','Mumbai','2023-01-15'),('C002','Bob','Delhi','2023-02-10'),('C003','Charlie','Chennai','2023-03-05'),('C004','Diana','Kolkata','2023-04-01');

alter table cust1 modify cust_id varchar(20);

select * from cust1;

-- 2. Products Table
create table prod1(prod_id varchar(20), prod_name varchar(20),category varchar(20),price decimal(10,2));

insert into prod1 values('P101','Laptop','Electronics',50000),('P102','Smartphone','Electronics',30000),('P103','Headphones','Accessories',2000),('P104','Chair','Furniture',1500);

select * from prod1;

-- 3. Sales Table
create table sales1(sale_id int, cust_id varchar(20),prod_id varchar(20),quantity int,sale_date date, region varchar(20),total_amount decimal(10,2));

insert into sales1 values(1,'C001','P101',2,'2024-01-15',"North",100000),(2,'C002','P102',1,'2024-01-20',"South",30000),(3,'C001','P103',3,'2024-01-25',"North",6000),(4,'C003','P101',1,'2024-02-01',"East",50000),(5,'C004','P104',4,'2024-02-10',"West",6000);

select * from sales1;	

-- List all customers from Delhi.
select * from cust1 where city ="delhi";

-- Find total sales amount for each customer.
select cust_id,sum(total_amount)as Total_Sales_Amt from sales1 group by cust_id;

-- Get names of products sold more than once.
select prod_id, sum(quantity) as total_qty from sales1 group by prod_id having sum(quantity) >1;

-- Find the most expensive product.
select prod_name, price from prod1 order by price desc limit 1;

-- Count total number of sales in each region.
select Region,count(*) as Region_Count from sales1 group by region;

-- Find customer names who bought products in the month of January 2024.
select Distinct c.cust_name from cust1 c join sales1 s on c.cust_id = s.cust_id where sale_date between '2024-01-01' and '2024-01-31';

-- List all sales with product and customer names.
select s.sale_id,c.cust_name,p.prod_name,s.quantity,s.total_amount from sales1 s join cust1 c on s.cust_id = c.cust_id join prod1 p on p.prod_id = s.prod_id;

-- Which city has the highest total sales?
select c.city, sum(s.total_amount) as city_sales from cust1 c join sales1 s on c.cust_id = s.cust_id group by c.city order by city_sales desc limit 1; 

-- Show the top 2 customers by total sales amount.
select cust_id,sum(total_amount) as Total_sales from sales1 group by cust_id order by Total_sales desc limit 2;

-- Get a list of products that were never sold.
SELECT * FROM Prod1 WHERE prod_id NOT IN (SELECT DISTINCT prod_id FROM Sales1);

-- Which product generated the highest total revenue?
select p.prod_name,sum(s.Total_amount) as Total_Revenue from sales1 s join prod1 p on s.prod_id = p.prod_id group by prod_name order by Total_Revenue desc limit 1;

-- Find all sales where quantity sold is more than the average quantity.
select * from sales1 where quantity > (select avg(quantity) as avg_qty from sales1);

-- List customers and their total number of purchases.
select c.cust_name, count(sale_id) as Total_Purchase from cust1 c left join sales1 s on c.cust_id = s.cust_id group by c.cust_name;

-- Display each customer's latest purchase date.
select cust_id, max(sale_date) as Latest_Purchase_Date from sales1 group by Cust_id;

-- Show total quantity sold per category.
select p.category,sum(s.quantity) as Total_Qty from prod1 p join sales1 s on P.prod_id = s.prod_id group by p.category;

-- Rank customers by their total sales.
select cust_id,Sum(total_amount) as Total_Sales, Rank() over(order by Sum(total_amount)desc) as Sale_Rank from sales1 group by cust_id;




