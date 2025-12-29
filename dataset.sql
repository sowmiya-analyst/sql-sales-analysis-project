create database sales_analysis;    

use sales_analysis;    

drop database sales_analysis;

create table customers 
(
   Customer_id varchar(50),
   Customer_name varchar(100),
   City varchar(50),
   Join_date int
);     

create table products 
(
  Product_id int,
  Product_name varchar(100),
  Category varchar(100), 
  price int
);    

create table orders  
(
  Order_id varchar(100),     
  Customer_id varchar(100),
  Product_id varchar(100), 
  Order_date int,
  Quantity int
);      

desc customers; 
desc products; 
desc orders;

ALTER TABLE customers
MODIFY Join_date DATE;   

ALTER TABLE Products
MODIFY Product_ID text; 

alter table orders
modify order_date date;

 
insert into customers( Customer_id, Customer_name, City, Join_date)
  value ( 'C001', 'Arun', 'Chennai', '2022-01-01'),
		( 'C002' , 'Priya' ,'Bangalore' , '2022-02-15'),
		( 'C003' , 'Ravi' , 'Hyderabad', '2022-03-20'),
		( 'C004' , 'Sneha' , 'Chennai' , '2022-04-18'), 
		( 'C005' , 'Karthik' , 'Coimbatore' , '2022-05-25'), 
		( 'C006' , 'Divya' , 'Bangalore' , '2022-06-12'), 	
        ( 'C007' , 'Manoj' , 'Chennai' , '2022-07-08'), 
        ( 'C008' , 'Aishwarya' , 'Hyderabad' , '2022-08-30');     
        
insert into Products(Product_ID , Product_Name, Category , Price) 
value ('P001' , 'Laptop' , 'Electronics' , 55000),
      ('P002' , 'Mobile' , 'Electronics' , 25000), 
      ('P003' , 'Headphone' , 'Accessories' , 3000),
      ('P004' , 'Keyboard' , 'Accessories' , 1500),
      ('P005' , 'Office Chairs' , 'Furniture' , 7000), 
      ('P006' , 'Table' , 'Furniture' , 12000);   
      
INSERT INTO orders(order_id, customer_id, product_id, order_date, quantity)
VALUES('O001','C001','P001','2023-01-05',1),
('O002','C002','P002','2023-01-10',2),
('O003','C003','P003','2023-01-15',3),
('O004','C001','P004','2023-02-01',1),
('O005','C004','P002','2023-02-05',1),
('O006','C005','P005','2023-02-12',2),
('O007','C006','P001','2023-03-01',1),
('O008','C007','P006','2023-03-10',1),
('O009','C002','P003','2023-03-15',2),
('O010','C003','P002','2023-03-20',1),
('O011','C008','P001','2023-04-05',1),
('O012','C004','P006','2023-04-12',2);   

select * from customers;  
select * from products;
select * from orders;   

-- total sales amount per customer--
select c.customer_name, c.customer_id,
coalesce(sum(p.price * o.quantity),0) as total_amount
from customers c 
inner join orders o 
on  c.customer_id = o.customer_id 
inner join products p 
on p.product_id = o.Product_id 
group by c.customer_name, c.customer_id;
 
-- find total quantity sold and total revenue for each product--
select p.product_name, 
coalesce(sum(o.quantity),0) as total_quantity,
coalesce(sum(p.price*o.quantity),0) as total_revenue 
from products p 
left join orders o 
on p.product_id = o.product_id
group by p.product_name;   

-- Total revenue by product category--
select p.category, 
coalesce(sum(p.price*o.quantity),0) as Total_revenue
from products p
left join orders o
on p.product_id = o.product_id
group by p.category;    

-- Monthly sales trend --
select
 extract(month from o.order_date) as month,
 sum(p.price * o.quantity) as Total_sales
 from products p
 left join orders o
 on p.product_id = o.product_id
 group by month;    
 
-- Highest selling product--
select P.Product_name, 
sum(o.quantity * p.price) as total_sales
from products p 
left join orders o
on o.product_id = p.product_id
group by p.product_name 
order by total_sales desc 
limit 3 ;   

-- customers who purchased more than once --
select c.customer_name, c.customer_id,
count(o.order_id) as total_order
from customers c 
left join orders o 
on c.customer_id = o .customer_id 
group by c.customer_name, c.customer_id
having count(o.order_id) > 1; 
 
-- Rank customers based total sales --
select c.customer_name, 
Coalesce(sum(o.quantity*p.price),0) as total_sales, 
Rank() over( order by sum(o.quantity * p.price) desc ) as sales_Rank 
from Customers c 
left join orders o 
on c.customer_id = o.customer_id 
left join products p 
on p.product_id = o.product_id 
group by c.customer_name;
