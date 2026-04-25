create database b1;
use b1;
drop database b1;

create table customers(
	cus_id int primary key auto_increment,
    full_name varchar(100) not null,
    phone varchar(15) not null,
    address varchar(100) not null,
    customer_type enum ('Normal', 'VIP')
);

create table products(
	pro_id int primary key auto_increment,
    product_name varchar(100) not null,
    category varchar(100) not null,
    price decimal(10,2) not null,
	stock INT NOT NULL DEFAULT 0
);

create table orders(
    or_id int primary key auto_increment,
    
    cus_id int,
	FOREIGN KEY (cus_id) REFERENCES customers(cus_id),
    
    order_date date ,
    status enum('completed','cancelled')
);

create table order_details(
	orde_id int primary key auto_increment,
    
    or_id int , 
    foreign key (or_id) references orders(or_id),
    
    pro_id int,
    foreign key (pro_id) references products(pro_id),
    
    quantity int  not null ,
    total_price decimal(10,2)
    
);
-- 7 khách hàng 
INSERT INTO customers (full_name, phone, address, customer_type) 
VALUES
('Nguyễn VIP 1', '0911', 'Hà Nội', 'VIP'),
('Trần VIP 2', '0922', 'Sài Gòn', 'VIP'),
('Lê Normal 1', '0933', 'Đà Nẵng', 'Normal'),
('Phạm Normal 2', '0944', 'Cần Thơ', 'Normal'),
('Hoàng Normal 3', '0955', 'Hải Phòng', 'Normal'),
('Đặng Chưa Mua 1', '0966', 'Huế', 'Normal'),
('Bùi Chưa Mua 2', '0977', 'Lào Cai', 'Normal');

-- 10 sản phẩm 
insert into products (pro_id,product_name,category, price,stock)
value   
('iPhone 15', 'Dien tu', 25000000, 10),
('Loa Bluetooth', 'Dien tu', 2000000, 5),
('Macbook M3', 'Dien tu', 35000000, 0), -- Stock = 0
('Ao Thun', 'Thoi trang', 300000, 100),
('Quan Jean', 'Thoi trang', 500000, 50),
('Vay Nu', 'Thoi trang', 600000, 30),
('Ban Go', 'Noi that', 1500000, 10),
('Ghe Sofa', 'Noi that', 5000000, 5),
('Den Chùm', 'Noi that', 3000000, 12),
('Tu Sach', 'Noi that', 2000000, 8);

-- 5 đơn hàng 
 INSERT INTO orders (cus_id, order_date, status)
 VALUES
(1, '2024-03-01', 'completed'),
(2, '2024-03-02', 'completed'),
(3, '2024-03-03', 'completed'),
(4, '2024-03-04', 'completed'),
(5, '2024-03-05', 'cancelled');

-- 12 đơn hàng chi tiết
insert into order_details (or_id, product_id, quantity, total_price)
value 
(1, 1, 1, 25000000), -- Đơn 1 - SP 1
(1, 2, 2, 4000000),  -- Đơn 1 - SP 2
(1, 4, 1, 300000),   -- Đơn 1 - SP 3 (Đơn 1 có 3 SP)
(2, 5, 2, 1000000),
(2, 6, 1, 600000),
(3, 7, 1, 1500000),
(3, 8, 1, 5000000),
(4, 9, 1, 3000000),
(4, 10, 2, 4000000),
(5, 3, 1, 35000000), -- Chi tiết đơn cancelled
(5, 1, 1, 25000000),
(5, 2, 1, 2000000);


-- Khách hàng vừa mua mất 5 sản phẩm có ID = 1. Hãy viết lệnh để trừ đi 5 đơn vị trong cột stock của sản phẩm đó.
update products
set stock = stock - 5 
WHERE pro_id = 1 AND stock >= 5;


