show databases;
use college;

-- 1. Customers Table
create table cust1 (cust_id varchar(20), cust_name varchar(20), city varchar(20), join_date date);

-- 2. Products Table
create table prod1(prod_id varchar(20), prod_name varchar(20),category varchar(20),price decimal(10,2));

-- 3. Sales Table
create table sales1(sale_id int, cust_id varchar(20),prod_id varchar(20),quantity int,sale_date date, region varchar(20),total_amount decimal(10,2));

