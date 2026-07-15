-- =====================================
-- SAMPLE DATA
-- =====================================

-- CUSTOMERS

INSERT INTO customers (full_name, email, phone, city, join_date) VALUES
('Phan Minh Đức','duc.phan@example.com','0912345001','Đà Nẵng','2025-02-03'),
('Ngô Thị Lan','lan.ngo@example.com','0912345002','Hà Nội','2025-02-15'),
('Trịnh Quốc Bảo','bao.trinh@example.com','0912345003','Hải Phòng','2025-03-01'),
('Đinh Hoài Nam','nam.dinh@example.com','0912345004','Quy Nhơn','2025-03-12'),
('Lưu Gia Hân','han.luu@example.com','0912345005','Huế','2025-04-08'),
('Tạ Thanh Tùng','tung.ta@example.com','0912345006','Vinh','2025-04-22'),
('Cao Nhật Huy','huy.cao@example.com','0912345007','Nha Trang','2025-05-06'),
('Mai Khánh Ly','ly.mai@example.com','0912345008','Hồ Chí Minh','2025-05-20'),
('Phùng Quốc Khánh','khanh.phung@example.com','0912345009','Cần Thơ','2025-06-04'),
('Lâm Thu Trang','trang.lam@example.com','0912345010','Bình Dương','2025-06-18');

-- PRODUCTS

INSERT INTO products (product_name, category, price, stock_quantity) VALUES
('iPad Air M3','Tablet',18990000,18),
('Samsung Galaxy Tab S10','Tablet',17200000,20),
('Lenovo ThinkPad E16','Laptop',24500000,10),
('HP Pavilion 15','Laptop',19800000,14),
('Loa JBL Flip 7','Âm thanh',2950000,40),
('Tai nghe AirPods 4','Âm thanh',4490000,35),
('Chuột Razer DeathAdder V3','Gaming',1690000,60),
('Bàn phím Keychron K8','Gaming',2490000,30),
('Màn hình ASUS TUF 27"', 'Màn hình',6490000,16),
('Màn hình Samsung Odyssey G5','Màn hình',7990000,12),
('SSD Kingston NV3 1TB','Linh kiện',1950000,45),
('RAM Corsair 32GB DDR5','Linh kiện',3490000,28),
('Webcam Razer Kiyo','Phụ kiện',2390000,22),
('Ổ cứng Seagate 4TB','Linh kiện',2890000,25),
('Máy in Canon G3770','Văn phòng',5390000,15);

-- ORDERS

INSERT INTO orders (customer_id, order_date, total_amount, status) VALUES
(3,'2025-07-02',26190000,'CONFIRMED'),
(5,'2025-07-04',17200000,'PENDING'),
(8,'2025-07-06',8180000,'SHIPPED'),
(1,'2025-07-08',4490000,'CANCELLED'),
(10,'2025-07-09',22990000,'CONFIRMED'),
(6,'2025-07-11',9980000,'SHIPPED'),
(4,'2025-07-12',2950000,'PENDING'),
(2,'2025-07-13',5740000,'CONFIRMED');

-- ORDER DETAILS

INSERT INTO order_details (order_id, product_id, quantity, unit_price) VALUES

-- Order 1 (2 sản phẩm)
(1,3,1,24500000),
(1,7,1,1690000),

-- Order 2 (1 sản phẩm)
(2,2,1,17200000),

-- Order 3 (3 sản phẩm)
(3,10,1,7990000),
(3,13,1,2390000),
(3,7,1,1690000),

-- Order 4 (1 sản phẩm)
(4,6,1,4490000),

-- Order 5 (2 sản phẩm)
(5,1,1,18990000),
(5,11,2,2000000),

-- Order 6 (3 sản phẩm)
(6,12,2,3490000),
(6,5,1,2950000),
(6,7,1,1690000),

-- Order 7 (1 sản phẩm)
(7,5,1,2950000),

-- Order 8 (3 sản phẩm)
(8,15,1,5390000),
(8,13,1,2390000),
(8,7,1,1690000);