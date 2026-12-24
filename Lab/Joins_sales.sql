use sales;

-- Question 1 
select order_id,customers.customer_id,customer_name
from customers inner JOIN orders
on customers.customer_id = orders.customer_id;

-- Question 2 
select customers.customer_id, customer_name, order_id 
from customers right join orders
on orders.customer_id = customers.customer_id;

-- Question 3 
select a.employee_id, concat(a.last_name,'',a.first_name) as 'Employee Name'
       ,b.employee_id as 'Supervisor ID' 
       ,concat(b.last_name,'',b.first_name) as 'Supervisor Name'
from employees a inner join employees b
on a.supervisor_id = b.employee_id;

-- Question 4 
select distinct A.customer_id, A.customer_name, A.country
from customers A inner join customers B 
on A.customer_id <> B.customer_id
where A.country = B.country
order by customer_id ASC;

-- Question 5 
select
order_id,customer_name,
concat(first_name,'',last_name) as 'Employee Name',
order_date
from employees E inner join orders O
on E.employee_id = O.employee_id
inner join customers C
on C.customer_id = O.customer_id
order by order_id asc;
