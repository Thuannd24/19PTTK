CREATE DATABASE IF NOT EXISTS 19PTTK;
USE 19PTTK;

CREATE TABLE tblMember (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(255) NOT NULL,
    password VARCHAR(255) NOT NULL,
    name VARCHAR(255),
    dateOfBirth DATE,
    address VARCHAR(255),
    email VARCHAR(255),
    phone VARCHAR(255)
);

CREATE TABLE tblEmployee (
    role VARCHAR(255),
    tblMemberid INT,
    PRIMARY KEY (tblMemberid),
    FOREIGN KEY (tblMemberid) REFERENCES tblMember(id)
);

CREATE TABLE tblSalesStaff (
    tblMemberid INT PRIMARY KEY,
    FOREIGN KEY (tblMemberid) REFERENCES tblMember(id)
);

CREATE TABLE tblWarehouseStaff (
    tblMemberid INT PRIMARY KEY,
    FOREIGN KEY (tblMemberid) REFERENCES tblMember(id)
);

CREATE TABLE tblSupplier (
    tblMemberid INT PRIMARY KEY,
    FOREIGN KEY (tblMemberid) REFERENCES tblMember(id)
);

CREATE TABLE tblCustomer (
    tblMemberid INT PRIMARY KEY,
    FOREIGN KEY (tblMemberid) REFERENCES tblMember(id)
);

CREATE TABLE tblMemberCard (
    id INT PRIMARY KEY AUTO_INCREMENT,
    issueDate DATE,
    cardType VARCHAR(255),
    tblCustomerid INT,
    FOREIGN KEY (tblCustomerid) REFERENCES tblCustomer(tblMemberid)
);

CREATE TABLE tblTable (
    id INT PRIMARY KEY AUTO_INCREMENT,
    tableNumber INT,
    capacity INT,
    status VARCHAR(255)
);

CREATE TABLE tblReservation (
    id INT PRIMARY KEY AUTO_INCREMENT,
    status VARCHAR(255),
    reservationTime DATE,
    createAt DATE,
    note VARCHAR(255),
    tblCustomerid INT,
    tblTableid INT,
    FOREIGN KEY (tblCustomerid) REFERENCES tblCustomer(tblMemberid),
    FOREIGN KEY (tblTableid) REFERENCES tblTable(id)
);

CREATE TABLE tblOrder (
    id INT PRIMARY KEY AUTO_INCREMENT,
    totalAmount FLOAT,
    orderDate DATE,
    status VARCHAR(255),
    orderChannel VARCHAR(255),
    note VARCHAR(255),
    tblCustomerid INT,
    FOREIGN KEY (tblCustomerid) REFERENCES tblCustomer(tblMemberid)
);

CREATE TABLE tblInvoice (
    id INT PRIMARY KEY AUTO_INCREMENT,
    totalAmount FLOAT,
    discount FLOAT,
    paymentMethod VARCHAR(255),
    tblSalesStaffid INT,
    tblOrderid INT,
    tblReservationid INT,
    tblCustomerid INT,
    FOREIGN KEY (tblSalesStaffid) REFERENCES tblSalesStaff(tblMemberid),
    FOREIGN KEY (tblOrderid) REFERENCES tblOrder(id),
    FOREIGN KEY (tblReservationid) REFERENCES tblReservation(id),
    FOREIGN KEY (tblCustomerid) REFERENCES tblCustomer(tblMemberid)
);

CREATE TABLE tblDish (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255),
    price FLOAT,
    description VARCHAR(255),
    status VARCHAR(255)
);

CREATE TABLE tblOrderDetail (
    id INT PRIMARY KEY AUTO_INCREMENT,
    quantity INT,
    tblOrderid INT,
    tblDishid INT,
    FOREIGN KEY (tblOrderid) REFERENCES tblOrder(id),
    FOREIGN KEY (tblDishid) REFERENCES tblDish(id)
);

CREATE TABLE tblCombo (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255),
    price FLOAT,
    status VARCHAR(255)
);

CREATE TABLE tblComboOrderDetail (
    id INT PRIMARY KEY AUTO_INCREMENT,
    quantity INT,
    tblOrderid INT,
    tblComboid INT,
    FOREIGN KEY (tblOrderid) REFERENCES tblOrder(id),
    FOREIGN KEY (tblComboid) REFERENCES tblCombo(id)
);

CREATE TABLE tblComboDish (
    id INT PRIMARY KEY AUTO_INCREMENT,
    quantity INT,
    tblComboid INT,
    tblDishid INT,
    FOREIGN KEY (tblComboid) REFERENCES tblCombo(id),
    FOREIGN KEY (tblDishid) REFERENCES tblDish(id)
);

CREATE TABLE tblIngredients (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255),
    price FLOAT,
    unit VARCHAR(255),
    expireDate DATE,
    status VARCHAR(255)
);

CREATE TABLE tblImportReceipt (
    id INT PRIMARY KEY AUTO_INCREMENT,
    importDate DATE,
    totalAmount FLOAT,
    tblWarehouseStaffid INT,
    tblSupplierid INT,
    FOREIGN KEY (tblWarehouseStaffid) REFERENCES tblWarehouseStaff(tblMemberid),
    FOREIGN KEY (tblSupplierid) REFERENCES tblSupplier(tblMemberid)
);

CREATE TABLE tblImportReceiptDetail (
    id INT PRIMARY KEY AUTO_INCREMENT,
    quantity INT,
    tblImportReceiptid INT,
    tblIngredientsid INT,
    FOREIGN KEY (tblImportReceiptid) REFERENCES tblImportReceipt(id),
    FOREIGN KEY (tblIngredientsid) REFERENCES tblIngredients(id)
);

-- Thêm thành viên (Nguyễn Thuân và các khách hàng khác)
INSERT INTO tblMember (username, password, name, dateOfBirth, address, email, phone)
VALUES 
('ngthuan', '123456', 'Nguyễn Thuân', '1990-01-01', 'Hà Nội', 'ngthuan@gmail.com', '0123456789'),
('nganle', '123456', 'Lê Thị Ngân', '1992-02-02', 'Hải Phòng', 'nganle@gmail.com', '0987654321'),
('minhvu', '123456', 'Vũ Minh', '1995-03-03', 'Đà Nẵng', 'minhvu@gmail.com', '0911222333');

-- Thêm khách hàng từ member
INSERT INTO tblCustomer (tblMemberid) VALUES (1), (2), (3);

-- Thêm bàn
INSERT INTO tblTable (tableNumber, capacity, status) VALUES (5, 4, 'available');
INSERT INTO tblTable (tableNumber, capacity, status) VALUES (3, 4, 'available');
INSERT INTO tblTable (tableNumber, capacity, status) VALUES (7, 6, 'available');

-- Thêm đặt bàn cho nhiều khách hàng
INSERT INTO tblReservation (status, reservationTime, createAt, tblCustomerid, tblTableid)
VALUES 
('confirmed', '2025-10-01', '2025-09-30', 1, 1),
('pending', '2025-10-02', '2025-09-30', 1, 2),
('confirmed', '2025-10-03', '2025-09-30', 2, 3),
('pending', '2025-10-04', '2025-09-30', 3, 1);

-- Thêm món ăn
INSERT INTO tblDish (name, price, description, status) VALUES 
('Phở bò', 45000, 'Phở truyền thống với thịt bò', 'available'),
('Cá kho tộ', 60000, 'Cá basa kho với nước mắm', 'available'),
('Cơm rang hải sản', 70000, 'Cơm chiên với tôm và mực', 'available'),
('Bún chả', 40000, 'Bún chả Hà Nội thơm ngon', 'available'),
('Gà nướng lá chanh', 85000, 'Gà nướng với lá chanh đặc trưng', 'available'),
('Lẩu thái', 120000, 'Lẩu thái chua cay hải sản', 'available'),
('Bò lúc lắc', 95000, 'Bò lúc lắc sốt tiêu đen', 'available'),
('Canh chua cá lóc', 65000, 'Canh chua cá lóc miền Tây', 'available'),
('Nem rán', 35000, 'Nem rán truyền thống', 'available'),
('Sườn xào chua ngọt', 80000, 'Sườn heo xào chua ngọt', 'available'),
('Mì xào hải sản', 75000, 'Mì xào với tôm, mực, rau củ', 'available');

-- Thêm order (đơn đặt món) cho nhiều khách hàng
INSERT INTO tblOrder (totalAmount, orderDate, status, orderChannel, note, tblCustomerid)
VALUES 
(160000, '2025-10-01', 'confirmed', 'offline', NULL, 1),
(60000, '2025-10-03', 'confirmed', 'offline', NULL, 2),
(70000, '2025-10-04', 'pending', 'offline', NULL, 3);

-- Thêm chi tiết order
INSERT INTO tblOrderDetail (quantity, tblOrderid, tblDishid) VALUES 
(2, 1, 1), -- 2 Phở bò cho Nguyễn Thuân
(1, 1, 3), -- 1 Cơm rang hải sản cho Nguyễn Thuân
(1, 2, 2), -- 1 Cá kho tộ cho Lê Thị Ngân
(1, 3, 3); -- 1 Cơm rang hải sản cho Vũ Minh

-- Thêm nhân viên quản lý và các nhân viên khác
INSERT INTO tblMember (username, password, name, dateOfBirth, address, email, phone)
VALUES 
('admin', 'admin123', 'Nguyễn Văn Quản Lý', '1980-01-01', 'Hà Nội', 'admin@pttk.com', '0900000001'),
('nv1', '123456', 'Trần Thị Nhân Viên', '1993-05-10', 'Hải Dương', 'nv1@pttk.com', '0900000002'),
('nv2', '123456', 'Lê Văn Nhân Viên', '1994-08-15', 'Nam Định', 'nv2@pttk.com', '0900000003');

-- Gán vai trò cho nhân viên (ví dụ: admin là quản lý, nv1 và nv2 là nhân viên)
INSERT INTO tblEmployee (role, tblMemberid) VALUES
('manager', 4),
('staff', 5),
('staff', 6);

-- Thêm dữ liệu cho bảng SalesStaff và WarehouseStaff (manager, staff)
-- Giả sử: admin là manager, nv1 là sales staff, nv2 là warehouse staff
INSERT INTO tblSalesStaff (tblMemberid) VALUES (4); -- admin là manager kiêm sales staff
INSERT INTO tblSalesStaff (tblMemberid) VALUES (5); -- nv1 là sales staff
INSERT INTO tblWarehouseStaff (tblMemberid) VALUES (6); -- nv2 là warehouse staff
--- -------------------------------------------------------------------------
-- ===============================
-- THÊM MỚI THÀNH VIÊN (MEMBER)
-- ===============================
INSERT INTO tblMember (username, password, name, dateOfBirth, address, email, phone) VALUES
('ncc_hongphuc', '123456', 'CTY TNHH Hồng Phúc', '1985-01-01', 'Hà Nội', 'contact@hongphuc.vn', '0901111001'),          -- id ~ 7 (Supplier)
('ncc_dailoc',   '123456', 'Công ty Đại Lộc',     '1986-02-02', 'Hải Phòng', 'info@dailoc.vn',   '0901111002'),          -- id ~ 8 (Supplier)
('kh_hoamai',    '123456', 'Trần Hoa Mai',        '1996-04-14', 'Hà Nội', 'hoa.mai@gmail.com',   '0912345001'),          -- id ~ 9 (Customer)
('kh_tuandat',   '123456', 'Nguyễn Tuấn Đạt',     '1994-07-21', 'Đà Nẵng', 'tuan.dat@gmail.com', '0912345002'),          -- id ~ 10 (Customer)
('kh_hiep',      '123456', 'Lý Văn Hiệp',         '1990-12-12', 'HCM',     'hiep.ly@gmail.com',  '0912345003'),          -- id ~ 11 (Customer)
('kh_quynh',     '123456', 'Phạm Thu Quỳnh',      '1998-05-30', 'Hà Nội', 'quynh.pham@gmail.com','0912345004'),          -- id ~ 12 (Customer)
('kh_thanh',     '123456', 'Bùi Đức Thành',       '1993-09-09', 'HCM',     'thanh.bui@gmail.com','0912345005'),          -- id ~ 13 (Customer)
('kh_khanh',     '123456', 'Đoàn Nhật Khánh',     '1997-11-11', 'Huế',     'khanh.doan@gmail.com','0912345006'),         -- id ~ 14 (Customer)
('nv_sale2',     '123456', 'Vũ Thị Thu',          '1995-03-03', 'Hà Nội', 'thu.vu@pttk.com',     '0900000004'),          -- id ~ 15 (Sales)
('nv_kho2',      '123456', 'Đặng Quốc Hùng',      '1992-06-06', 'HCM',     'hung.dang@pttk.com', '0900000005');          -- id ~ 16 (Warehouse)

-- ===============================
-- PHÂN LOẠI MEMBER THÀNH CÁC VAI TRÒ
-- ===============================
-- Nhà cung cấp
INSERT INTO tblSupplier (tblMemberid) VALUES (7), (8);

-- Khách hàng mới
INSERT INTO tblCustomer (tblMemberid) VALUES (9), (10), (11), (12), (13), (14);

-- Nhân viên
INSERT INTO tblEmployee (role, tblMemberid) VALUES
('staff', 15),
('staff', 16);

INSERT INTO tblSalesStaff (tblMemberid) VALUES (15);       -- Bổ sung sales
INSERT INTO tblWarehouseStaff (tblMemberid) VALUES (16);   -- Bổ sung kho

-- ===============================
-- THẺ THÀNH VIÊN (MEMBER CARD) CHO KHÁCH HÀNG MỚI
-- ===============================
INSERT INTO tblMemberCard (issueDate, cardType, tblCustomerid) VALUES
('2025-09-15', 'silver', 9),
('2025-09-15', 'silver', 10),
('2025-09-20', 'gold',   11),
('2025-09-25', 'silver', 12),
('2025-10-01', 'gold',   13),
('2025-10-05', 'platinum', 14);

-- ===============================
-- BÀN (TABLES) BỔ SUNG
-- (Giả định đã có id 1..3, thêm mới tiếp)
-- ===============================
INSERT INTO tblTable (tableNumber, capacity, status) VALUES
(1, 2,  'available'),
(2, 2,  'available'),
(4, 4,  'available'),
(6, 6,  'available'),
(8, 6,  'available'),
(9, 8,  'available'),
(10, 10,'available'),
(11, 4, 'available'),
(12, 4, 'available'),
(13, 2, 'available');

-- ===============================
-- MÓN ĂN (DISHES) BỔ SUNG
-- (Đã có 11 món, thêm từ id ~12 trở đi)
-- ===============================
INSERT INTO tblDish (name, price, description, status) VALUES
('Bánh xèo',             45000,  'Bánh xèo giòn ăn kèm rau sống', 'available'),
('Bánh cuốn',            40000,  'Bánh cuốn nhân thịt mộc nhĩ',    'available'),
('Bò nhúng giấm',        150000, 'Thịt bò nhúng giấm cuốn bánh tráng', 'available'),
('Chả cá Lã Vọng',       130000, 'Chả cá thì là, ăn kèm bún',      'available'),
('Gỏi cuốn tôm thịt',    35000,  'Cuốn tôm thịt chấm tương',       'available'),
('Ốc len xào dừa',       90000,  'Ốc len béo xào nước cốt dừa',    'available'),
('Hàu nướng mỡ hành',    120000, 'Hàu sữa nướng mỡ hành',          'available'),
('Cơm tấm sườn bì chả',  55000,  'Cơm tấm Sài Gòn',                 'available'),
('Bún bò Huế',           50000,  'Bún bò cay nhẹ, đậm đà',         'available'),
('Bánh mì thịt',         30000,  'Bánh mì pate thịt nguội',        'available');

-- ===============================
-- COMBO MỚI + LIÊN KẾT MÓN TRONG COMBO
-- ===============================
INSERT INTO tblCombo (name, price, status) VALUES
('Combo Trưa Nhẹ',        95000,  'available'),
('Combo Gia Đình 4',     320000,  'available'),
('Combo Hải Sản',        280000,  'available');

-- Giả định id món: dùng các món sẵn có (1..11) và mới (12..21)
-- Gắn món vào combo (số lượng mỗi món trong combo)
INSERT INTO tblComboDish (quantity, tblComboid, tblDishid) VALUES
(1, 1, 1),   -- Phở bò
(1, 1, 12),  -- Bánh xèo
(2, 2, 6),   -- Lẩu thái
(2, 2, 11),  -- Mì xào hải sản
(2, 2, 9),   -- Nem rán
(2, 3, 7),   -- Bò lúc lắc
(2, 3, 17),  -- Hàu nướng mỡ hành
(2, 3, 20);  -- Bún bò Huế

-- ===============================
-- ĐẶT BÀN (RESERVATIONS) BỔ SUNG
-- ===============================
INSERT INTO tblReservation (status, reservationTime, createAt, note, tblCustomerid, tblTableid) VALUES
('confirmed', '2025-10-05', '2025-10-01', 'Sinh nhật nhỏ',           9,  4),
('pending',   '2025-10-06', '2025-10-02', NULL,                      10, 5),
('confirmed', '2025-10-07', '2025-10-03', 'Tiếp khách',              11, 6),
('cancelled', '2025-10-08', '2025-10-03', 'Khách báo bận',           12, 7),
('confirmed', '2025-10-10', '2025-10-05', 'Gia đình 6 người',        13, 8),
('confirmed', '2025-10-12', '2025-10-06', NULL,                      14, 9),
('pending',   '2025-10-15', '2025-10-10', 'Bố trí bàn gần cửa sổ',   1,  10),
('confirmed', '2025-10-18', '2025-10-12', NULL,                      2,  11),
('confirmed', '2025-10-20', '2025-10-13', 'Khách VIP',               3,  12),
('confirmed', '2025-11-02', '2025-10-25', 'Kỷ niệm ngày cưới',       9,  13);

-- ===============================
-- ĐƠN HÀNG (ORDERS) BỔ SUNG
-- ===============================
INSERT INTO tblOrder (totalAmount, orderDate, status, orderChannel, note, tblCustomerid) VALUES
(135000, '2025-10-05', 'confirmed', 'offline', 'Đi cùng 2 người', 9),
(95000,  '2025-10-06', 'confirmed', 'online',  NULL,             10),
(280000, '2025-10-07', 'confirmed', 'offline', 'Dùng combo',     11),
(120000, '2025-10-10', 'confirmed', 'online',  NULL,             12),
(185000, '2025-10-12', 'confirmed', 'offline', NULL,             13),
(200000, '2025-10-15', 'pending',   'offline', 'Chờ xác nhận',   14),
(175000, '2025-10-18', 'confirmed', 'offline', NULL,             1),
(320000, '2025-10-20', 'confirmed', 'offline', 'Combo gia đình', 2),
(150000, '2025-10-20', 'cancelled', 'online',  'Khách hủy',      3),
(95000,  '2025-11-02', 'confirmed', 'offline', 'Ăn trưa',        9);

-- ===============================
-- CHI TIẾT ĐƠN HÀNG (ORDER DETAILS) BỔ SUNG
-- (Giả định id đơn mới tự tăng sau các đơn cũ 1..3 -> đơn mới có id 4..13)
-- ===============================
-- Order 4 (kh_hoamai): 1 Phở bò + 1 Bánh xèo
INSERT INTO tblOrderDetail (quantity, tblOrderid, tblDishid) VALUES
(1, 4, 1),
(1, 4, 12);

-- Order 5 (kh_tuandat): 1 Combo Trưa Nhẹ sẽ ghi ở ComboOrderDetail, thêm 1 Bánh cuốn
INSERT INTO tblOrderDetail (quantity, tblOrderid, tblDishid) VALUES
(1, 5, 13);

-- Order 6 (kh_hiep): dùng Combo Hải Sản -> ComboOrderDetail

-- Order 7 (kh_quynh): 2 Lẩu thái
INSERT INTO tblOrderDetail (quantity, tblOrderid, tblDishid) VALUES
(2, 7, 6);

-- Order 8 (kh_thanh): 1 Bò lúc lắc + 1 Hàu nướng mỡ hành
INSERT INTO tblOrderDetail (quantity, tblOrderid, tblDishid) VALUES
(1, 8, 7),
(1, 8, 17);

-- Order 9 (kh_khanh): 3 Bún chả
INSERT INTO tblOrderDetail (quantity, tblOrderid, tblDishid) VALUES
(3, 9, 4);

-- Order 10 (member 1): 1 Cơm tấm + 1 Bánh mì
INSERT INTO tblOrderDetail (quantity, tblOrderid, tblDishid) VALUES
(1, 10, 19),
(1, 10, 21);

-- Order 11 (member 2): dùng Combo Gia Đình 4 -> ComboOrderDetail

-- Order 12 (member 3): bị hủy, vẫn ghi nhận chọn món trước hủy
INSERT INTO tblOrderDetail (quantity, tblOrderid, tblDishid) VALUES
(1, 12, 2);

-- Order 13 (kh_hoamai 2025-11-02): 1 Combo Trưa Nhẹ -> ComboOrderDetail

-- ===============================
-- CHI TIẾT ĐƠN COMBO (COMBO ORDER DETAILS)
-- ===============================
INSERT INTO tblComboOrderDetail (quantity, tblOrderid, tblComboid) VALUES
(1, 5, 1),   -- Order 5: Combo Trưa Nhẹ
(1, 6, 3),   -- Order 6: Combo Hải Sản
(1, 11, 2),  -- Order 11: Combo Gia Đình 4
(1, 13, 1);  -- Order 13: Combo Trưa Nhẹ

-- ===============================
-- HÓA ĐƠN (INVOICE) BỔ SUNG
-- (tham chiếu sales staff: 4,5,15 ; order: 1..13; reservation có thể NULL)
-- ===============================
INSERT INTO tblInvoice (totalAmount, discount, paymentMethod, tblSalesStaffid, tblOrderid, tblReservationid, tblCustomerid) VALUES
(160000, 0,      'cash',      4, 1, NULL, 1),    -- cho đơn cũ id 1
(60000,  0,      'cash',      5, 2, NULL, 2),    -- cho đơn cũ id 2
(70000,  0,      'cash',      5, 3, NULL, 3),    -- cho đơn cũ id 3
(135000, 0,      'card',      15, 4, NULL, 9),
(95000,  5000,   'card',      5,  5, NULL, 10),
(280000, 10000,  'transfer',  4,  6, NULL, 11),
(120000, 0,      'cash',      5,  7, NULL, 12),
(185000, 0,      'cash',      15, 8, NULL, 13),
(0,      0,      'none',      4,  9, NULL, 14),    -- đơn pending/chưa thanh toán có thể đặt 0
(320000, 20000,  'transfer',  4, 11, NULL, 2),
(0,      0,      'none',      5, 12, NULL, 3),     -- đơn cancelled
(95000,  0,      'cash',      15, 13, NULL, 9);

-- ===============================
-- NGUYÊN LIỆU (INGREDIENTS)
-- ===============================
INSERT INTO tblIngredients (name, price, unit, expireDate, status) VALUES
('Thịt bò thăn',     220000, 'kg', '2026-01-15', 'good'),
('Bánh phở',          35000, 'kg', '2025-12-30', 'good'),
('Tôm sú',           280000, 'kg', '2025-12-10', 'good'),
('Mực ống',          260000, 'kg', '2025-12-08', 'good'),
('Xương ống',         90000, 'kg', '2025-12-20', 'good'),
('Bánh tráng',        40000, 'kg', '2026-01-05', 'good'),
('Rau sống tổng hợp', 20000, 'kg', '2025-11-20', 'good'),
('Hàu sữa',          180000, 'kg', '2025-11-25', 'good'),
('Bún tươi',          30000, 'kg', '2025-12-05', 'good'),
('Gia vị tổng hợp',   50000, 'kg', '2026-02-01', 'good');

-- ===============================
-- PHIẾU NHẬP (IMPORT RECEIPT) + CHI TIẾT
-- ===============================
-- Giả định thủ kho: 6 và 16 ; nhà cung cấp: 7,8
INSERT INTO tblImportReceipt (importDate, totalAmount, tblWarehouseStaffid, tblSupplierid) VALUES
('2025-09-25', 950000, 6, 7),
('2025-10-05', 1250000, 16, 8),
('2025-10-20', 780000, 16, 7);

-- Giả định id phiếu nhập mới tự tăng là 1..3 (nếu trước đó chưa có)
-- Receipt 1
INSERT INTO tblImportReceiptDetail (quantity, tblImportReceiptid, tblIngredientsid) VALUES
(10, 1, 2),   -- 10kg Bánh phở
(5,  1, 5),   -- 5kg Xương ống
(3,  1, 10);  -- 3kg Gia vị

-- Receipt 2
INSERT INTO tblImportReceiptDetail (quantity, tblImportReceiptid, tblIngredientsid) VALUES
(6,  2, 1),   -- 6kg Thịt bò
(8,  2, 3),   -- 8kg Tôm
(5,  2, 4);   -- 5kg Mực

-- Receipt 3
INSERT INTO tblImportReceiptDetail (quantity, tblImportReceiptid, tblIngredientsid) VALUES
(12, 3, 9),   -- 12kg Bún tươi
(20, 3, 7),   -- 20kg Rau sống
(10, 3, 6);   -- 10kg Bánh tráng
