/* ========================================================================= */
/* 03_ADVANCED_OBJECTS.sql - TẠO CÁC ĐỐI TƯỢNG NÂNG CAO                      */
/* ========================================================================= */

USE QL_QUANLIHOITRANG;
GO

-- XÓA CÁC ĐỐI TƯỢNG CŨ NẾU TỒN TẠI ĐỂ TRÁNH LỖI KHI CHẠY LẠI
IF OBJECT_ID('SP_AddCustomer','P') IS NOT NULL DROP PROCEDURE SP_AddCustomer;
IF OBJECT_ID('SP_AddCustomer2','P') IS NOT NULL DROP PROCEDURE SP_AddCustomer2;
IF OBJECT_ID('SP_UpdateProduct','P') IS NOT NULL DROP PROCEDURE SP_UpdateProduct;
IF OBJECT_ID('SP_UpdateProductPrice','P') IS NOT NULL DROP PROCEDURE SP_UpdateProductPrice;
IF OBJECT_ID('SP_GetOrdersByStatus','P') IS NOT NULL DROP PROCEDURE SP_GetOrdersByStatus;
IF OBJECT_ID('SP_GetOrdersByStatus2','P') IS NOT NULL DROP PROCEDURE SP_GetOrdersByStatus2;
IF OBJECT_ID('SP_GetOrdersByDateRange','P') IS NOT NULL DROP PROCEDURE SP_GetOrdersByDateRange;
IF OBJECT_ID('SP_SearchProductByName','P') IS NOT NULL DROP PROCEDURE SP_SearchProductByName;
IF OBJECT_ID('FN_GetOrderTotal','FN') IS NOT NULL DROP FUNCTION FN_GetOrderTotal;
IF OBJECT_ID('FN_GetProductsByStatus','IF') IS NOT NULL DROP FUNCTION FN_GetProductsByStatus;
IF OBJECT_ID('TRG_UpdateStock_OnDelete','TR') IS NOT NULL DROP TRIGGER TRG_UpdateStock_OnDelete;
IF OBJECT_ID('TRG_UpdateStock_OnUpdate','TR') IS NOT NULL DROP TRIGGER TRG_UpdateStock_OnUpdate;
GO

-- =========================================================================
-- I. STORED PROCEDURES
-- =========================================================================

-- SP them khach hang.sql & themkhachhangmoi(códttrunglap).sql: SP_AddCustomer2 là bản hoàn chỉnh
CREATE PROCEDURE SP_AddCustomer
    @Name NVARCHAR(120),
    @Address NVARCHAR(300),
    @Phone VARCHAR(15)
AS
BEGIN
    SET NOCOUNT ON;
    -- Kiểm tra tên và số điện thoại rỗng
    IF(LTRIM(RTRIM(@Name)) = '' OR @Name IS NULL)
    BEGIN
        PRINT N'Lỗi: Tên khách hàng không được để trống!';
        RETURN;
    END;

    IF(LTRIM(RTRIM(@Phone)) = '' OR @Phone IS NULL)
    BEGIN
        PRINT N'Lỗi: Số điện thoại không được để trống!';
        RETURN;
    END;

    -- Kiểm tra số điện thoại trùng lặp
    IF EXISTS (SELECT 1 FROM Customer WHERE Phone = @Phone)
    BEGIN
        PRINT N'Lỗi: Số điện thoại đã tồn tại!';
        RETURN;
    END;

    INSERT INTO Customer (Name, Address, Phone)
    VALUES (@Name, @Address, @Phone);

    PRINT N'Thêm khách hàng thành công!';
END;
GO

-- capnhatgia&tonkhosanpham.sql
CREATE PROCEDURE SP_UpdateProduct
    @ProductID INT,
    @NewPrice DECIMAL(12,2),
    @NewStock INT
AS
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Product WHERE ProductID = @ProductID)
    BEGIN
        PRINT N'Lỗi: Sản phẩm không tồn tại!';
        RETURN;
    END;
    IF (@NewPrice <= 0)
    BEGIN
        PRINT N'Lỗi: Giá phải lớn hơn 0!';
        RETURN;
    END;
    IF (@NewStock < 0)
    BEGIN
        PRINT N'Lỗi: Tồn kho phải ≥ 0!';
        RETURN;
    END;

    UPDATE Product
    SET UnitPrice = @NewPrice, StockQty = @NewStock
    WHERE ProductID = @ProductID;

    PRINT N'Cập nhật sản phẩm thành công!';
END;
GO

-- Capnhatgiasanpham.sql
CREATE PROCEDURE SP_UpdateProductPrice
    @ProductID INT,
    @NewPrice DECIMAL(12,2)
AS
BEGIN
    IF (@NewPrice <= 0)
    BEGIN
        PRINT N'Lỗi: Giá mới phải lớn hơn 0!';
        RETURN;
    END;
    IF NOT EXISTS (SELECT 1 FROM Product WHERE ProductID = @ProductID)
    BEGIN
        PRINT N'Lỗi: Sản phẩm không tồn tại!';
        RETURN;
    END;

    UPDATE Product
    SET UnitPrice = @NewPrice
    WHERE ProductID = @ProductID;

    PRINT N'Cập nhật giá thành công!';
END;
GO

-- Locdonhangtheotrangthai.sql
CREATE PROCEDURE SP_GetOrdersByStatus
    @Status VARCHAR(20)
AS
BEGIN
    IF (@Status NOT IN ('Paid', 'Draft', 'Cancelled'))
    BEGIN
        PRINT N'Lỗi: Trạng thái không hợp lệ! Chỉ được dùng: Paid, Draft, Cancelled.';
        RETURN;
    END;

    SELECT 
        O.OrderID, O.CustomerID, O.EmployeeID, O.OrderDate, O.Status
    FROM [Order] O
    WHERE O.Status = @Status
    ORDER BY O.OrderID DESC;
END;
GO

-- timkiemdonhangtheokhoangngay.sql
CREATE PROCEDURE SP_GetOrdersByDateRange
    @StartDate DATETIME,
    @EndDate DATETIME
AS
BEGIN
    IF (@StartDate IS NULL OR @EndDate IS NULL)
    BEGIN
        PRINT N'Lỗi: Ngày không được để trống!';
        RETURN;
    END;
    IF (@EndDate < @StartDate)
    BEGIN
        PRINT N'Lỗi: Ngày kết thúc phải >= ngày bắt đầu!';
        RETURN;
    END;

    SELECT 
        OrderID, CustomerID, EmployeeID, OrderDate, Status
    FROM [Order]
    WHERE OrderDate BETWEEN @StartDate AND @EndDate
    ORDER BY OrderDate;
END;
GO

-- timkiemsanphamtheoten(keyword).sql
CREATE PROCEDURE SP_SearchProductByName
    @Keyword NVARCHAR(100)
AS
BEGIN
    IF (@Keyword IS NULL OR LTRIM(RTRIM(@Keyword)) = '')
    BEGIN
        PRINT N'Lỗi: Từ khóa tìm kiếm không được để trống!';
        RETURN;
    END;

    SELECT 
        ProductID, Name, Description, UnitPrice, StockQty, Status
    FROM Product
    WHERE Name LIKE '%' + @Keyword + '%';
END;
GO

-- =========================================================================
-- II. FUNCTIONS
-- =========================================================================

-- FUNCTION1-TINHTONGTIENDONHANG.sql
CREATE FUNCTION FN_GetOrderTotal
(
    @OrderID INT
)
RETURNS DECIMAL(12,2)
AS
BEGIN
    DECLARE @Total DECIMAL(12,2);

    IF NOT EXISTS (SELECT 1 FROM [Order] WHERE OrderID = @OrderID)
        RETURN NULL;

    SELECT @Total = SUM(LineTotal)
    FROM Order_Item
    WHERE OrderID = @OrderID;

    RETURN @Total;
END;
GO

-- SQLQuery58-travedanhsachsanphamtheotrang.sql
CREATE FUNCTION FN_GetProductsByStatus
(
    @Status TINYINT   -- 1 = đang bán, 0 = ngừng bán
)
RETURNS TABLE
AS
RETURN
(
    SELECT 
        ProductID, Name, Description, UnitPrice, StockQty, Status
    FROM Product
    WHERE Status = @Status
);
GO

-- =========================================================================
-- III. VIEWS
-- =========================================================================

-- DANHSACHSANPHAMKEMTONKHO-VIEW 1.sql
CREATE VIEW V_Product_Stock AS
SELECT 
    ProductID, Name, UnitPrice, StockQty, Status
FROM Product;
GO

-- locsanphamcotonkhothap.sql
CREATE VIEW V_LowStock_Product AS
SELECT 
    ProductID, Name, UnitPrice, StockQty
FROM Product
WHERE StockQty < 50;
GO

-- Danh sách đơn hàng kèm tên khách + tên nhân viên.sql
CREATE VIEW V_Order_Info AS
SELECT 
    O.OrderID, O.OrderDate, O.Status,
    C.CustomerID, C.Name AS CustomerName,
    E.EmployeeID, E.FullName AS EmployeeName
FROM [Order] O
JOIN Customer C ON O.CustomerID = C.CustomerID
JOIN Employee E ON O.EmployeeID = E.EmployeeID;
GO

-- Chitietdonhang.sql
CREATE VIEW V_Order_Detail AS
SELECT 
    O.OrderID, O.OrderDate, O.Status,
    P.ProductID, P.Name AS ProductName,
    OI.Qty, OI.UnitPrice, OI.LineTotal
FROM [Order] O
JOIN Order_Item OI ON O.OrderID = OI.OrderID
JOIN Product P ON OI.ProductID = P.ProductID;
GO

-- donhang+soluongsanpham+tongtien.sql (Tổng hợp số lượng sản phẩm và tổng tiền)
CREATE VIEW V_Order_Summary AS
SELECT 
    O.OrderID, O.OrderDate, O.Status,
    COUNT(OI.ProductID) AS TotalProducts,
    SUM(OI.LineTotal) AS TotalAmount
FROM [Order] O
JOIN Order_Item OI ON O.OrderID = OI.OrderID
GROUP BY O.OrderID, O.OrderDate, O.Status;
GO

-- Tongtientheodonhang.sql (Tương tự V_Order_Summary nhưng chỉ tính tổng tiền)
CREATE VIEW V_Order_Total AS
SELECT 
    O.OrderID, O.OrderDate, O.Status,
    SUM(OI.LineTotal) AS TotalAmount
FROM [Order] O
JOIN Order_Item OI ON O.OrderID = OI.OrderID
GROUP BY O.OrderID, O.OrderDate, O.Status;
GO

-- soluongsanphamtheodon.sql (Tương tự V_Order_Summary)
CREATE VIEW V_Order_ProductCount AS
SELECT 
    O.OrderID, O.OrderDate,
    COUNT(OI.ProductID) AS TotalProducts
FROM [Order] O
JOIN Order_Item OI ON O.OrderID = OI.OrderID
GROUP BY O.OrderID, O.OrderDate;
GO

-- doanhthukhachhang.sql
CREATE VIEW V_Customer_Revenue AS
SELECT 
    C.CustomerID, C.Name AS CustomerName,
    SUM(OI.LineTotal) AS TotalRevenue
FROM Customer C
JOIN [Order] O ON C.CustomerID = O.CustomerID
JOIN Order_Item OI ON O.OrderID = OI.OrderID
GROUP BY C.CustomerID, C.Name;
GO

-- doanhthutheotungsanpham.sql
CREATE VIEW V_Product_Revenue AS
SELECT
    P.ProductID, P.Name AS ProductName,
    SUM(OI.LineTotal) AS TotalRevenue
FROM Product P
JOIN Order_Item OI ON P.ProductID = OI.ProductID
GROUP BY P.ProductID, P.Name;
GO

-- sanpham+khuyenmai.sql
CREATE VIEW V_Product_Promotion AS
SELECT 
    P.ProductID, P.Name AS ProductName, P.UnitPrice,
    Promo.PromotionID, Promo.Name AS PromotionName,
    Promo.DiscountPercent, Promo.StartDate, Promo.EndDate
FROM Promotion_Product PP
JOIN Product P ON PP.ProductID = P.ProductID
JOIN Promotion Promo ON PP.PromotionID = Promo.PromotionID;
GO

-- =========================================================================
-- IV. TRIGGERS
-- =========================================================================

-- capnhattonkhokhiXoaOrder_item.sql: Trả lại tồn kho khi xóa Order_Item
CREATE TRIGGER TRG_UpdateStock_OnDelete
ON Order_Item
AFTER DELETE
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE P
    SET P.StockQty = P.StockQty + D.Qty
    FROM Product P
    JOIN deleted D ON P.ProductID = D.ProductID;
END;
GO

-- UPDATE Order_Item.sql: Cập nhật tồn kho khi thay đổi Qty trong Order_Item
CREATE TRIGGER TRG_UpdateStock_OnUpdate
ON Order_Item
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;
    -- Kiểm tra trường hợp tăng số lượng mà vượt tồn kho
    IF EXISTS (
        SELECT 1
        FROM inserted I
        JOIN deleted D ON I.OrderID = D.OrderID AND I.ProductID = D.ProductID
        JOIN Product P ON I.ProductID = P.ProductID
        WHERE (I.Qty - D.Qty) > P.StockQty
    )
    BEGIN
        RAISERROR (N'Số lượng cập nhật vượt quá tồn kho!', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END;

    -- Cập nhật tồn kho theo chênh lệch (Qty_new - Qty_old)
    UPDATE P
    SET P.StockQty = P.StockQty - (I.Qty - D.Qty)
    FROM Product P
    JOIN inserted I ON P.ProductID = I.ProductID
    JOIN deleted D ON I.ProductID = D.ProductID;
END;
GO

-- =========================================================================
-- V. INDEXES
-- =========================================================================

-- BangOrderDate.sql
CREATE INDEX IX_Order_OrderDate ON [Order] (OrderDate);
GO

-- TangToctruyvanlocdonhang.sql
CREATE INDEX IX_Order_Status ON [Order] (Status);
GO

-- truyvan.sql
CREATE INDEX IX_Customer_Name ON dbo.Customer(Name);
GO

-- TaoChiMuctrenGiaSanPham.sql
CREATE INDEX IX_Product_UnitPrice ON Product (UnitPrice);
GO

-- taomuctimkiemnhanh.sql
CREATE INDEX IX_Product_Name ON Product (Name);
GO

-- taoindextrencot.sql
CREATE INDEX IX_Product_Description ON Product (Description);
GO