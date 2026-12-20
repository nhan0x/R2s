-- List Question 
-- Reuturn all columns and rows customers
select customer_id,customer_name,contact_name,address,city,postal_code,country
from customers;

-- Select all the different countries from the "Customers" table => use key distinct 
select distinct country
from customers;

-- Select all customers from VN
select * 
from customers
where country = 'VN';

-- Lists the number of customers in each country
select country, count(customer_id) as NumberofCustomers 
from customers
group by country;

-- Lists the number of customers in each country. Only include countries with more than 1 customer
select country, count(customer_id) as NumberofCustomers
from customers
group by country
having count(customer_id) >= 2;

-- Sort the customers alphabetical by CustomerName
-- Sử dụng order by là để sắp xếp dễ đọc dễ tra cứu kết quả tăng dần ASC or giảm dần DESC.
SELECT customer_id, customer_name, country 
FROM customers 
Order By customer_name;