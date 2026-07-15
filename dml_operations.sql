-- INSERT CUSTOMERS (10 khách hàng)

INSERT INTO customers (full_name, email, phone, city, join_date) VALUES
('Nguyễn Văn An', 'an@gmail.com', '0901111111', 'Hồ Chí Minh', '2025-01-10'),
('Trần Thị Bình', 'binh@gmail.com', '0902222222', 'Hà Nội', '2025-02-15'),
('Lê Minh Cường', 'cuong@gmail.com', '0903333333', 'Đà Nẵng', '2025-03-05'),
('Phạm Thu Dung', 'dung@gmail.com', '0904444444', 'Cần Thơ', '2025-03-18'),
('Hoàng Quốc Em', 'em@gmail.com', '0905555555', 'Hải Phòng', '2025-04-01'),
('Võ Thanh Giang', 'giang@gmail.com', '0906666666', 'Huế', '2025-04-20'),
('Đặng Hải Long', 'long@gmail.com', '0907777777', 'Nha Trang', '2025-05-10'),
('Bùi Ngọc Mai', 'mai@gmail.com', '0908888888', 'Biên Hòa', '2025-05-22'),
('Đỗ Khánh Nam', 'nam@gmail.com', '0909999999', 'Vũng Tàu', '2025-06-12'),
('Lý Thu Phương', 'phuong@gmail.com', '0910000000', 'Bình Dương', '2025-06-25');

-- INSERT PRODUCTS (15 sản phẩm)

INSERT INTO products (product_name, category, price, stock_quantity) VALUES
('Laptop Dell Inspiron', 'Laptop', 18000000, 20),
('Laptop Asus Vivobook', 'Laptop', 16500000, 15),
('MacBook Air M2', 'Laptop', 28000000, 10),
('Chuột Logitech M331', 'Phụ kiện', 450000, 100),
('Bàn phím AKKO 3068', 'Phụ kiện', 1200000, 50),
('Tai nghe Sony WH-CH520', 'Phụ kiện', 1500000, 40),
('iPhone 15', 'Điện thoại', 22000000, 25),
('Samsung Galaxy S24', 'Điện thoại', 20000000, 30),
('Xiaomi Redmi Note 14', 'Điện thoại', 6500000, 35),
('Màn hình LG 24 inch', 'Màn hình', 3200000, 18),
('Màn hình Dell 27 inch', 'Màn hình', 5600000, 12),
('SSD Samsung 1TB', 'Linh kiện', 2100000, 60),
('RAM Kingston 16GB', 'Linh kiện', 1300000, 80),
('Ổ cứng WD 2TB', 'Linh kiện', 1800000, 40),
('Webcam Logitech C920', 'Phụ kiện', 1900000, 25);

-- INSERT ORDERS (8 đơn hàng)

INSERT INTO orders (customer_id, order_date, total_amount, status) VALUES
(1, '2025-07-01', 18450000, 'CONFIRMED'),
(2, '2025-07-02', 22000000, 'SHIPPED'),
(3, '2025-07-03', 3600000, 'PENDING'),
(4, '2025-07-04', 6500000, 'CONFIRMED'),
(5, '2025-07-05', 29500000, 'SHIPPED'),
(6, '2025-07-06', 1200000, 'CANCELLED'),
(7, '2025-07-07', 7300000, 'PENDING'),
(8, '2025-07-08', 22800000, 'CONFIRMED');

-- INSERT ORDER DETAILS (16 dòng)

INSERT INTO order_details (order_id, product_id, quantity, unit_price) VALUES

-- Order 1
(1, 1, 1, 18000000),
(1, 4, 1, 450000),

-- Order 2
(2, 7, 1, 22000000),

-- Order 3
(3, 10, 1, 3200000),
(3, 13, 1, 1300000),

-- Order 4
(4, 9, 1, 6500000),

-- Order 5
(5, 3, 1, 28000000),
(5, 5, 1, 1200000),
(5, 4, 1, 450000),

-- Order 6
(6, 5, 1, 1200000),

-- Order 7
(7, 9, 1, 6500000),
(7, 12, 1, 2100000),

-- Order 8
(8, 8, 1, 20000000),
(8, 15, 1, 1900000),
(8, 4, 2, 450000),
(8, 13, 1, 1300000);

--UPDATE ELECTRONICS PRICE (10%)

UPDATE products
SET price = price*110/100
WHERE category = 'Electronics';

--UPDATE PHONE NUMBER FOR CUSTOMER WITH SPECIFIC EMAIL

UPDATE customers
SET phone = '0987654321'
WHERE email = 'duc.phan@example.com';

--UPDATE STATUS ORDER

UPDATE orders
SET status = 'CONFIRMED'
WHERE status = 'PENDING';

--DELETE STOCK

DELETE FROM products
WHERE stock_quantity = 0;

--DELETE CUSTOMER WITH NO ORDERS

DELETE FROM customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM orders
);