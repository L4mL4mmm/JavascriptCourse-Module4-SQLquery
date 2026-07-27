-- ===================================================
-- BÀI 5: THIẾT KẾ MỐI QUAN HỆ DATABASE HỆ THỐNG
-- ===================================================

USE LibraryDB;

-- 1. Tạo bảng Customers
CREATE TABLE IF NOT EXISTS Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(255) NOT NULL,
    Email VARCHAR(100)
);

-- 2. Tạo bảng Orders có FK tới Customers
CREATE TABLE IF NOT EXISTS Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    CustomerID INT,
    CONSTRAINT FK_Orders_Customers 
        FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
        ON DELETE CASCADE
);

-- 3. Thêm 2 khách hàng mẫu
INSERT INTO Customers (FullName, Email) 
VALUES 
    ('Lương Anh Minh', 'minh.la@example.com'),
    ('Tran Thi C', 'c.tran@example.com');

-- 4. Thêm 3 đơn hàng (2 đơn liên kết với CustomerID = 1)
INSERT INTO Orders (OrderDate, CustomerID) 
VALUES 
    ('2026-03-30 09:00:00', 1),
    ('2026-03-31 14:30:00', 1),
    ('2026-03-31 16:15:00', 2);

-- 5. Truy vấn JOIN hiển thị thông tin đơn hàng và tên khách hàng
SELECT 
    o.OrderID,
    o.OrderDate,
    c.FullName AS CustomerName
FROM Orders o
INNER JOIN Customers c ON o.CustomerID = c.CustomerID;