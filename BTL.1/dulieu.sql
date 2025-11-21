/* ========================================================================= */
/* 02_DATA_INSERT.sql - CHÈN DỮ LIỆU MẪU (DATA)                             */
/* ========================================================================= */

USE QL_QUANLIHOITRANG;
GO

-- 1. Chèn dữ liệu vào bảng Customer (ThemKhachHangvaoCUSTOMER.sql)
INSERT INTO Customer (Name, Address, Phone)
VALUES
(N'Nguyễn Minh Huyền',     N'Hà Đông – Hà Nội',       '0988123456'),
(N'Lưu Xuân Đại',          N'Nam Từ Liêm – Hà Nội',   '0912345678'),
(N'Nguyễn Trung Kiên',     N'Cầu Giấy – Hà Nội',      '0905123456'),
(N'Phạm Thu Trang',        N'Hoàng Mai – Hà Nội',     '0989222333'),
(N'Đỗ Anh Tuấn',           N'Ba Đình – Hà Nội',       '0912345123'),
(N'Lê Thảo My',            N'Long Biên – Hà Nội',     '0905667788'),
(N'Nguyễn Hữu Phước',      N'Đống Đa – Hà Nội',       '0977665544'),
(N'Trần Hải Nam',          N'Cầu Giấy – Hà Nội',      '0968123456'),
(N'Nguyễn Ngọc Lan',       N'Thanh Xuân – Hà Nội',    '0933111222'),
(N'Vũ Anh Đức',            N'Hà Đông – Hà Nội',       '0922123456'),
(N'Hoàng Thị Hằng',        N'Nam Từ Liêm – Hà Nội',   '0911999888'),
(N'Phạm Minh Quân',        N'Bắc Từ Liêm – Hà Nội',   '0904001122'),
(N'Bùi Thu Hương',         N'Gia Lâm – Hà Nội',       '0988111444'),
(N'Ngô Đức Bình',          N'Hai Bà Trưng – Hà Nội',  '0977555333'),
(N'Đinh Thùy Dung',        N'Sơn Tây – Hà Nội',       '0966778899');
GO

-- 2. Chèn dữ liệu vào bảng Employee (ThemNhanVienvaoEMPLOYEE.sql)
INSERT INTO Employee (FullName, Position)
VALUES
(N'Hoàng Việt Anh',       N'Bán hàng'),
(N'Vũ Bá Hoàng Duy',      N'Thu ngân'),
(N'Nguyễn Minh Huyền',    N'Quản lý'),
(N'Lê Huy Hoàng',         N'Kho'),
(N'Phạm Đức Toàn',        N'Tư vấn'),
(N'Lưu Xuân Đại',         N'Bán hàng'),
(N'Nguyễn Thái Sơn',      N'Kho'),
(N'Hoàng Thị Mai',        N'Thu ngân'),
(N'Đỗ Thanh Tùng',        N'Bán hàng'),
(N'Bùi Khánh Linh',       N'Chăm sóc khách hàng'),
(N'Nguyễn Lan Chi',       N'CSKH'),
(N'Võ Thanh Nam',         N'Bảo vệ'),
(N'Phạm Nhật Thiên',      N'Bán hàng'),
(N'Đinh Bảo Ngọc',        N'Thu ngân'),
(N'Ngô Tuấn Kiệt',        N'Quản lý phụ');
GO

-- 3. Chèn dữ liệu vào bảng Product (ThemSanPham.sql)
INSERT INTO Product (Name, Description, UnitPrice, StockQty)
VALUES
(N'Áo thun basic',        N'Vải cotton mềm mịn',              149000, 120),
(N'Quần jeans slimfit',   N'Denim co giãn',                   399000, 80),
(N'Áo khoác bomber',      N'Chống gió, màu đen',              599000, 40),
(N'Váy xòe caro',         N'Vải lụa mềm',                     299000, 60),
(N'Áo sơ mi trắng',       N'Công sở, form slim',              199000, 100),
(N'Áo polo cổ bẻ',        N'Vải cá sấu co giãn',              229000, 90),
(N'Quần tây nam đen',     N'Vải tuyết mưa chất lượng',        349000, 70),
(N'Quần kaki be',         N'Ống đứng, dễ phối đồ',            329000, 60),
(N'Chân váy chữ A',       N'Dạng dạ, màu nâu',                259000, 55),
(N'Đầm suông hoa nhí',    N'Phong cách dạo phố',              379000, 50),
(N'Áo cardigan len',      N'Mặc ngoài áo thun',               289000, 45),
(N'Áo khoác denim',       N'Màu xanh nhạt, unisex',           459000, 40),
(N'Quần short jean',      N'Xanh nhạt rách nhẹ',              249000, 80),
(N'Áo hoodie oversize',   N'Mũ trùm, nỉ bông',                 399000, 35),
(N'Áo len cao cổ',        N'Màu kem, ôm body',                319000, 30);
GO

-- 4. Chèn dữ liệu vào bảng Promotion (GanSanPhamVaoChuongTrinh.sql)
INSERT INTO Promotion (Name, Description, DiscountPercent, StartDate, EndDate)
VALUES
(N'Khuyến mãi mùa hè',           N'Giảm giá lớn cho đồ hè',                  15, '2025-06-01', '2025-06-30'),
(N'Black Friday',                N'Giảm giá toàn cửa hàng',                  40, '2025-11-20', '2025-11-30'),
(N'Giáng sinh an lành',          N'Ưu đãi mùa Noel',                          20, '2025-12-15', '2025-12-31'),
(N'Back To School',              N'Dành cho học sinh sinh viên',             10, '2025-08-15', '2025-09-05'),
(N'Tết Nguyên Đán',              N'Ưu đãi chào xuân',                         25, '2025-01-15', '2025-02-10'),
(N'Sale cuối tuần',              N'Áp dụng thứ 6 - CN hàng tuần',            5,  '2025-01-05', '2025-12-31'),
(N'Sinh nhật cửa hàng',          N'Flash sale mừng sinh nhật',               30, '2025-03-01', '2025-03-03'),
(N'Mừng khai trương cơ sở mới',  N'Ưu đãi cực lớn',                           35, '2025-04-20', '2025-04-30'),
(N'Sale đặc biệt 8/3',           N'Ưu đãi dành cho khách nữ',                 15, '2025-03-05', '2025-03-08'),
(N'Khuyến mãi tháng 9',          N'Giảm nhẹ các sản phẩm phổ biến',           8,  '2025-09-01', '2025-09-30');
GO

-- 5. Chèn dữ liệu vào bảng Order (ThemDonHangvaoORDER.sql)
INSERT INTO [Order] (CustomerID, EmployeeID, Status)
VALUES
(1,  1,  'Paid'),
(2,  2,  'Draft'),
(3,  3,  'Paid'),
(4,  4,  'Cancelled'),
(5,  5,  'Draft'),
(6,  6,  'Paid'),
(7,  7,  'Draft'),
(8,  8,  'Paid'),
(9,  9,  'Cancelled'),
(10, 10, 'Paid'),
(11, 11, 'Draft'),
(12, 12, 'Paid'),
(13, 13, 'Draft'),
(14, 14, 'Cancelled'),
(15, 15, 'Paid');

-- Chèn thêm đơn hàng (OrderID.sql)
INSERT INTO [Order] (CustomerID, EmployeeID, Status)
VALUES (1, 1, 'Paid'); -- OrderID 16
INSERT INTO [Order] (CustomerID, EmployeeID, OrderDate, Status)
VALUES (1, 1, GETDATE(), 'Paid'); -- OrderID 17
GO

-- 6. Chèn dữ liệu vào bảng Order_Item (DuLieuChiTietDonHang.sql)
INSERT INTO Order_Item (OrderID, ProductID, Qty, UnitPrice)
VALUES
(1,  1, 2, 149000),
(1,  2, 1, 399000),

(2,  3, 1, 599000),
(2,  4, 1, 299000),

(3,  5, 2, 199000),
(3,  6, 1, 229000),

(4,  7, 1, 349000),
(4,  8, 2, 329000),

(5,  9, 1, 259000),
(5,  10, 1, 379000),

(6,  11, 1, 289000),
(6,  12, 1, 459000),

(7,  13, 2, 249000),
(7,  14, 1, 399000),

(8,  15, 1, 319000),
(8,  1,  1, 149000),

(9,  2,  1, 399000),
(9,  3,  2, 599000),

(10, 4, 1, 299000),
(10, 5, 2, 199000),

(11, 6, 1, 229000),
(11, 7, 1, 349000),

(12, 8, 2, 329000),
(12, 9, 1, 259000),

(13, 10, 1, 379000),
(13, 11, 2, 289000),

(14, 12, 1, 459000),
(14, 13, 1, 249000),

(15, 14, 1, 399000),
(15, 15, 1, 319000);

-- Chèn dữ liệu cho OrderID 17 (thử nghiệm vượt kho thất bại)
INSERT INTO Order_Item (OrderID, ProductID, Qty, UnitPrice)
VALUES (17, 2, 2, 399000);
GO