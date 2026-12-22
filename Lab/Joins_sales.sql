use sales;

-- Question 1 
select order_id,customers.customer_id,customer_name
from customers inner JOIN orders
on customers.customer_id = orders.customer_id;

-- Question 2 
select customers.customer_id, customer_name, order_id 
from customers right join orders
on orders.customer_id = customers.customer_id;

select * from orders;