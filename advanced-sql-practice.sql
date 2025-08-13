drop table if exists orders;
drop table if exists customers;

create table customers (
  id int primary key auto_increment,
  first_name varchar(50),
  last_name varchar(50),
  email varchar(100)
);

create table orders (
  id int primary key,
  customer_id int null,
  order_date date,
  total_amount decimal(10, 2),
  foreign key (customer_id) references customers(id)
);

insert into customers (id, first_name, last_name, email) values
(1, 'John', 'Doe', 'john@example.com'),
(2, 'Jane', 'Smith', 'jane@example.com'),
(3, 'Alice', 'Smith', 'alice@example.com'),
(4, 'Bob', 'Brown', 'bob@example.com');

insert into orders (id, customer_id, order_date, total_amount) values
(1, 1, '2023-01-01', 100.00),
(2, 1, '2023-02-01', 150.00),
(3, 2, '2023-01-01', 200.00),
(4, 3, '2023-04-01', 250.00),
(5, 3, '2023-04-01', 300.00),
(6, NULL, '2023-04-01', 100.00);
select * from customers;
select * from orders;
SELECT customer_id, SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id;
select * from customers;
SELECT customer_id, order_date, SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id;
SELECT customer_id, order_date, SUM(total_amount) AS total_spent
FROM orders
GROUP BY customer_id, order_date;
select customer_id, sum(total_amount) as total_spent
from orders
where total_amout>200
group by customer_id;
select customer_id, sum(total_amout) as total_spent
from orders
group by customer_id
having sum(total_amout)>200;
select * from orders;
SELECT orders.id, customers.first_name, customers.last_name, orders.order_date, orders.total_amount
FROM orders
INNER JOIN customers ON orders.customer_id = customers.id;
select orders.id, customers.first_name, customers.last_name, orders.order_date, orders.total_amount
from orders
left join customers on orders.customer_id=customers.id;
SELECT id, order_date, total_amount, customer_id
FROM orders
WHERE customer_id IN (SELECT id FROM customers WHERE last_name = 'Smith');
SELECT order_date
FROM (SELECT id, order_date, total_amount FROM orders) AS order_summary;