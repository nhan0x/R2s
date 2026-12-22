USE bikeStores;
select * from customers;
-- DML - Lab 02: BikeStores Database
-- Questions:

-- 1) Retrieve the first name, last name, and email of all customers
select first_name, last_name, email
from customers;

-- 2) Returns the customers located in California (state is CA)
select * from customers
where state = 'CA';

-- 3) Sorts the customers by their first names in ascending order
select * 
from customers 
order by first_name asc;

-- 4) Returns all the cities of customers located in California and the number of customers in each city
select city, count(customer_id) as NumberOfCustomers
from customers 
where state = 'CA'
group by city;

-- 5) Return the city in California which has more than ten customers
select city, count(customer_id) as NumberOfCustomers
from customers 
where state = 'CA'
group by city
having count(customer_id);

select * from products;
-- 6) Retrieve the product name and model year from the "products" table where the list price is from 1000 to 2000
select product_name,model_year
from products
where list_price between 1000 and 2000;

select * from staffs;
-- 7) Retrieve the first name and email from the "staffs" table where the active status is 1
select first_name, email
from staffs
where active = '1';

select * from products;
-- 8) Retrieve the product name and brand ID from the "products" table where the model year is 2016 and the list price is greater than 1000
select product_name, brand_id, list_price 
from products 
where model_year = 2016 and list_price >=1000;

select * from orders;
-- 9) Retrieve the order ID and customer ID from the "orders" table where the shipped date is not null
select order_id, customer_id
from orders
where shipped_date is not null;

select * from order_items;
-- 10) Retrieve the product ID, list price and quantity from the "order_items" table where the discount is greater than 0 and quantity equal 2
select product_id, list_price, quantity
from order_items
where discount >= 0 and quantity = 2;

select * from stocks;
-- 11) Find Stores with more than 5 Products in Stock and ordered by the number of products 
select store_id, count(product_id) as NumberOfProducts
from stocks
where quantity > 0
group by store_id
having count(product_id)>5
order by NumberOfProducts asc;

select * from customers;
-- 12) This query retrieves customers whose email address ends with "@yahoo.com" and orders the result by customer name
select * 
from customers 
where email like '%@yahoo.com'
order by first_name and last_name;

select * from products;
-- 13) This query calculates the average list price of products for each category and includes only categories with an average price greater than 500, ordered by the average price in descending order.
select category_id, avg(list_price) as AveragePrice
from products
group by category_id
having avg(list_price) > 500
order by AveragePrice desc;

select * from products;
-- 14) This query counts the total number of products for each brand and includes only brands that have more than 2 products, ordering the result by the total number of products in descending order.
select brand_id, count(product_id) as totalProducts
from products
group by brand_id
having count(product_id) > 2
order by totalProducts desc;


