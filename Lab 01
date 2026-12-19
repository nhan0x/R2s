CREATE DATABASE IF NOT EXISTS sales;
USE sales;


CREATE TABLE if not exists employees(
	employee_id INT AUTO_INCREMENT PRIMARY KEY,
    last_name VARCHAR(20) not null,
    first_name VARCHAR(10) not null,
    birth_date date,
    supervisor_id INT
);
create table if not exists customers(
	customer_id int auto_increment primary key,
    customer_name varchar(255),
    contact_name varchar(255),
    address varchar(255),
    city varchar(255),
    postal_code varchar(10),
    country varchar(50)
);
create table if not exists orders(
	order_id int auto_increment primary key,
    employee_id int,
    customer_id int,
    order_date datetime default current_timestamp,
    total decimal(10,2),
    order_status varchar(200),
    payment_method varchar(200),
    foreign key (employee_id) references employees(employee_id),
    foreign key (customer_id) references customers(customer_id)
);


INSERT INTO employees (last_name, first_name, birth_date, supervisor_id)
VALUES
('Nguyen', 'An', '1990-05-12', NULL),
('Tran', 'Binh', '1988-08-20', 1),
('Le', 'Cuong', '1992-03-15', 1),
('Pham', 'Dung', '1995-11-25', 2),
('Hoang', 'Em', '1993-07-09', 2),
('Vo', 'Giang', '1987-01-30', 1),
('Dang', 'Hanh', '1996-09-18', 3),
('Bui', 'Khanh', '1991-12-05', 3),
('Do', 'Linh', '1994-04-22', 6),
('Ngo', 'Minh', '1998-06-14', 6);

INSERT INTO customers
(customer_name, contact_name, address, city, postal_code, country)
VALUES
('ABC Company', 'Nguyen Van Nam', '12 Nguyen Trai', 'Ho Chi Minh City', '700000', 'VN'),
('Sunrise Trading', 'Tran Thi Lan', '25 Le Loi', 'Ha Noi', '100000', 'VN'),
('Green Farm', 'Le Van Hung', '18 Tran Phu', 'Da Nang', '550000', 'VN'),
('Ocean Foods', 'Pham Minh Tuan', '45 Vo Van Tan', 'Ho Chi Minh City', '700000', 'VN'),
('Golden Star', 'Hoang Thu Ha', '32 Hai Ba Trung', 'Ha Noi', '100000', 'VN'),
('Blue Sky Ltd', 'Vo Quang Huy', '56 Nguyen Hue', 'Da Nang', '550000', 'VN'),
('Happy Life', 'Dang Ngoc Anh', '78 Tran Hung Dao', 'Can Tho', '900000', 'VN'),
('Fresh Market', 'Bui Thanh Long', '90 Cach Mang Thang 8', 'Ho Chi Minh City', '700000', 'VN'),
('Smart Tech', 'Do Hoai Nam', '15 Dien Bien Phu', 'Ha Noi', '100000', 'VN'),
('Royal Furniture', 'Ngo Minh Quan', '22 Le Duan', 'Da Nang', '550000', 'VN'),
('Viet Star', 'Nguyen Thanh Phong', '10 Nguyen Van Cu', 'Ho Chi Minh City', '700000', 'VN'),
('An Phat Co', 'Tran Quoc Bao', '35 Phan Chu Trinh', 'Ha Noi', '100000', 'VN'),
('Mekong Export', 'Le Thi Mai', '40 Hung Vuong', 'Can Tho', '900000', 'VN'),
('Tech World', 'Pham Duc Anh', '55 Nguyen Dinh Chieu', 'Ho Chi Minh City', '700000', 'VN'),
('Happy Home', 'Hoang Van Khoa', '60 Bach Dang', 'Da Nang', '550000', 'VN'),
('New Vision', 'Vo Thi Hoa', '75 Ly Thuong Kiet', 'Ha Noi', '100000', 'VN'),
('Sunshine Group', 'Dang Minh Duc', '80 Nguyen Cong Tru', 'Ho Chi Minh City', '700000', 'VN'),
('Green Earth', 'Bui Ngoc Son', '95 Tran Quang Khai', 'Can Tho', '900000', 'VN'),
('Fast Delivery', 'Do Thanh Tung', '100 Le Thanh Ton', 'Da Nang', '550000', 'VN'),
('Alpha Trading', 'Ngo Thi Kim', '120 Nguyen Van Linh', 'Ho Chi Minh City', '700000', 'VN'),
('Beta Corporation', 'Nguyen Duc Long', '130 Tran Hung Dao', 'Ha Noi', '100000', 'VN'),
('Gamma Services', 'Tran Minh Chau', '140 Le Loi', 'Da Nang', '550000', 'VN'),
('Delta Foods', 'Le Quang Vinh', '150 Nguyen Hue', 'Can Tho', '900000', 'VN'),
('Epsilon Store', 'Pham Thi Thao', '160 Vo Thi Sau', 'Ho Chi Minh City', '700000', 'VN'),
('Zeta Company', 'Hoang Minh Tri', '170 Pham Van Dong', 'Ha Noi', '100000', 'VN'),
('Eta Logistics', 'Vo Thanh Dat', '180 Nguyen Trai', 'Da Nang', '550000', 'VN'),
('Theta Group', 'Dang Thi Yen', '190 Hai Ba Trung', 'Can Tho', '900000', 'VN'),
('Iota Trading', 'Bui Van Phuc', '200 Le Duan', 'Ho Chi Minh City', '700000', 'VN'),
('Kappa Solutions', 'Do Thi My', '210 Tran Phu', 'Ha Noi', '100000', 'VN'),
('Lambda Enterprise', 'Ngo Quoc Viet', '220 Nguyen Van Cu', 'Da Nang', '550000', 'VN');

-- 3 khach hang theo de bai (Lab 01 - DML)
INSERT INTO customers
(customer_name, contact_name, address, city, postal_code, country)
VALUES
('Trần Bình', 'Trọng', 'Quận 8', 'HCM', '70000', 'VN'),
('Tran Bao', 'An', 'Bình Thạnh', 'HCM', '70000', 'VN'),
('Tasty', 'Finn', 'Streetroad 19B', 'Liverpool', 'L1 0AA', 'UK');

INSERT INTO orders
(employee_id, customer_id, order_date, total, order_status, payment_method)
VALUES
(1, 1, '2026-01-05 09:30:00', 1500000, 'Completed', 'Cash'),
(2, 2, '2026-01-06 10:15:00', 2500000, 'Completed', 'Bank Transfer'),
(3, 3, '2026-01-07 11:00:00', 3500000, 'Pending', 'Cash'),
(4, 4, '2026-01-08 14:20:00', 1200000, 'Processing', 'Credit Card'),
(5, 5, '2026-01-09 15:45:00', 4500000, 'Completed', 'Bank Transfer'),
(6, 6, '2026-01-10 08:30:00', 1800000, 'Cancelled', 'Cash'),
(7, 7, '2026-01-11 09:00:00', 2200000, 'Completed', 'Credit Card'),
(8, 8, '2026-01-12 13:10:00', 3200000, 'Pending', 'Bank Transfer'),
(9, 9, '2026-01-13 16:00:00', 2800000, 'Processing', 'Cash'),
(10, 10, '2026-01-14 10:30:00', 5100000, 'Completed', 'Credit Card'),
(1, 11, '2026-01-15 11:20:00', 1700000, 'Completed', 'Cash'),
(2, 12, '2026-01-16 12:00:00', 2600000, 'Pending', 'Bank Transfer'),
(3, 13, '2026-01-17 14:30:00', 3900000, 'Completed', 'Credit Card'),
(4, 14, '2026-01-18 15:00:00', 1400000, 'Processing', 'Cash'),
(5, 15, '2026-01-19 08:45:00', 4800000, 'Completed', 'Bank Transfer'),
(6, 16, '2026-01-20 09:15:00', 2100000, 'Pending', 'Credit Card'),
(7, 17, '2026-01-21 10:00:00', 3300000, 'Completed', 'Cash'),
(8, 18, '2026-01-22 11:30:00', 2900000, 'Cancelled', 'Bank Transfer'),
(9, 19, '2026-01-23 13:45:00', 4100000, 'Completed', 'Credit Card'),
(10, 20, '2026-01-24 14:15:00', 1600000, 'Processing', 'Cash'),
(1, 21, '2026-01-25 15:30:00', 5200000, 'Completed', 'Bank Transfer'),
(2, 22, '2026-01-26 08:00:00', 1900000, 'Pending', 'Credit Card'),
(3, 23, '2026-01-27 09:45:00', 3700000, 'Completed', 'Cash'),
(4, 24, '2026-01-28 10:20:00', 2400000, 'Processing', 'Bank Transfer'),
(5, 25, '2026-01-29 11:10:00', 4600000, 'Completed', 'Credit Card'),
(6, 26, '2026-01-30 12:40:00', 1300000, 'Pending', 'Cash'),
(7, 27, '2026-01-31 14:00:00', 3400000, 'Completed', 'Bank Transfer'),
(8, 28, '2026-02-01 15:20:00', 2700000, 'Cancelled', 'Credit Card'),
(9, 29, '2026-02-02 16:30:00', 4300000, 'Completed', 'Cash'),
(10, 30, '2026-02-03 17:00:00', 2000000, 'Processing', 'Bank Transfer');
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



