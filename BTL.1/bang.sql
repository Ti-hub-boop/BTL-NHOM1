/* ========================================================================= */
/* 01_SCHEMA_AND_OBJECTS.sql - TẠO CƠ SỞ DỮ LIỆU VÀ CÁC BẢNG (SCHEMA)       */
/* ========================================================================= */

-- 1. TẠO DATABASE
CREATE DATABASE QL_QUANLIHOITRANG;
GO
USE QL_QUANLIHOITRANG;
GO


-- 2. TẠO CÁC BẢNG CỐT LÕI

-- BangCUSTOMER.sql
CREATE TABLE Customer (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(120) NOT NULL,
    Address NVARCHAR(255),
    Phone VARCHAR(15)
);

-- BangEMPLOYEE.sql
CREATE TABLE Employee (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(120) NOT NULL,
    Position NVARCHAR(60)
);

-- BangPRODUCT.sql
CREATE TABLE Product (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(120) NOT NULL,
    Description NVARCHAR(500),
    UnitPrice DECIMAL(12,2) NOT NULL CHECK (UnitPrice >= 0),
    StockQty INT NOT NULL CHECK (StockQty >= 0),
    Status TINYINT NOT NULL DEFAULT 1 -- 1: Đang bán, 0: Ngừng bán
);

-- BangPROMOTION.sql
CREATE TABLE Promotion (
    PromotionID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(120) NOT NULL,
    Description NVARCHAR(500),
    DiscountPercent DECIMAL(5,2) CHECK (DiscountPercent BETWEEN 0 AND 100),
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    CONSTRAINT CK_Promo_Dates CHECK (StartDate <= EndDate)
);

-- BangORDER.sql
CREATE TABLE [Order] (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    EmployeeID INT NOT NULL,
    OrderDate DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    Status VARCHAR(20) NOT NULL CHECK (Status IN ('Draft','Paid','Cancelled')),
    CONSTRAINT FK_Order_Customer FOREIGN KEY (CustomerID)
        REFERENCES Customer(CustomerID),
    CONSTRAINT FK_Order_Employee FOREIGN KEY (EmployeeID)
        REFERENCES Employee(EmployeeID)
);

-- BangORDER_ITEM.sql
CREATE TABLE Order_Item (
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Qty INT NOT NULL CHECK (Qty > 0),
    UnitPrice DECIMAL(12,2) NOT NULL CHECK (UnitPrice >= 0),
    LineTotal AS (Qty * UnitPrice) PERSISTED, -- Tính tổng tiền trên dòng
    PRIMARY KEY (OrderID, ProductID),
    FOREIGN KEY (OrderID) REFERENCES [Order](OrderID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);

-- BangPROMOTION_PRODUCT.sql
CREATE TABLE Promotion_Product (
    PromotionID INT NOT NULL,
    ProductID INT NOT NULL,
    PRIMARY KEY (PromotionID, ProductID),
    FOREIGN KEY (PromotionID) REFERENCES Promotion(PromotionID),
    FOREIGN KEY (ProductID) REFERENCES Product(ProductID)
);