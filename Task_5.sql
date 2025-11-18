create database CustomerDB;
use CustomerDB;
show databases;
-- 1.create a  table orders and customers 
CREATE TABLE Customer(
customer_id int primary key auto_increment,
customer_name varchar(100) NOT NULL,
city varchar(100)
);
desc Customer;

CREATE TABLE Orders(
order_id int primary key,
order_date date,
amount decimal(10,2),
customer_id int,
FOREIGN KEY (customer_id) REFERENCES Customer(customer_id)
);
desc Orders;

INSERT into Customer (customer_name,city) values
('Arun','Chennai'),
('Priya','Madurai'),
('Durai','Tenkasi'),
('Raja','Coimbatore'),
('Balu','Salaem');
SELECT * FROM Customer;

INSERT INTO Orders(order_date,amount,customer_id) VALUES
('2025-01-10',5000,1),
('2025-01-08',4500,2),
('2025-03-14',3000,1),
('2025-01-20',2000,3),
('2025-01-10',1200,4);

SELECT Customer.customer_name,Orders.order_id,Orders.amount
FROM Customer
INNER JOIN Orders
ON Customer.customer_id = Orders.customer_id;

SELECT Customer.customer_name,Orders.order_id,Orders.amount
FROM Customer
LEFT JOIN Orders
ON Customer.customer_id = Orders.customer_id;