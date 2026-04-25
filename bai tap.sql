create database minimart_db;
use minimart_db;

create table customers (
    id int primary key auto_increment,
    full_name varchar(100) not null,
    phone varchar(15) unique,
    address varchar(255),
    customer_type enum('normal', 'vip') default 'normal'
);

create table products (
    id int primary key auto_increment,
    product_name varchar(100) not null,
    category varchar(50),
    price int check (price >= 0),
    stock int check (stock >= 0)
);

create table orders (
    id int primary key auto_increment,
    customer_id int,
    order_date date,
    status enum('completed', 'cancelled') default 'completed',
    foreign key (customer_id) references customers(id)
);

create table order_details (
    id int primary key auto_increment,
    order_id int,
    product_id int,
    quantity int check (quantity > 0),
    total_price int,
    foreign key (order_id) references orders(id),
    foreign key (product_id) references products(id)
);
insert into customers (full_name, phone, address, customer_type) values
('nguyen van a', '0900000001', 'ha noi', 'vip'),
('tran thi b', '0900000002', 'hai phong', 'normal'),
('le van c', '0900000003', 'da nang', 'vip'),
('pham thi d', '0900000004', 'hcm', 'normal'),
('hoang van e', '0900000005', 'ha noi', 'normal'),
('vu thi f', '0900000006', 'hai phong', 'normal'),
('do van g', '0900000007', 'hcm', 'normal');
insert into products (product_name, category, price, stock) values
('milk', 'food', 30000, 50),
('bread', 'food', 20000, 40),
('apple', 'food', 25000, 30),
('coke', 'drink', 15000, 60),
('pepsi', 'drink', 15000, 0),
('water', 'drink', 10000, 100),
('soap', 'household', 20000, 20),
('shampoo', 'household', 80000, 15),
('toothpaste', 'household', 30000, 25),
('detergent', 'household', 120000, 10);
insert into orders (customer_id, order_date, status) values
(1, '2024-01-10', 'completed'),
(2, '2024-01-12', 'completed'),
(3, '2024-01-15', 'cancelled'),
(4, '2024-01-18', 'completed'),
(1, '2024-01-20', 'completed');
insert into order_details (order_id, product_id, quantity, total_price) values
(1, 1, 2, 60000),
(1, 2, 1, 20000),
(2, 3, 2, 50000),
(2, 4, 1, 15000),
(3, 5, 1, 15000),
(3, 6, 2, 20000),
(4, 7, 1, 20000),
(4, 8, 1, 80000),
(5, 1, 3, 90000),
(5, 9, 2, 60000),
(5, 10, 1, 120000),
(5, 4, 1, 15000);
-- khách hàng vừa mua 5 sản phẩm id = 1
-- cần trừ stock đi 5 đơn vị
update products
set stock = stock - 5
where id = 1;
-- kiểm tra lại tồn kho sau khi cập nhật
select * from products where id = 1; 