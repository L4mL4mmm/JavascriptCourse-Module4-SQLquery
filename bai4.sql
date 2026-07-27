-- ===================================================
-- BÀI 4: THAY ĐỔI CẤU TRÚC VÀ DỌN DẸP DATABASE
-- ===================================================

USE LibraryDB;

-- 1. Thêm cột Price
ALTER TABLE Books 
ADD COLUMN Price DECIMAL(10, 2);

-- 2. Nâng độ dài cột Author lên VARCHAR(255)
ALTER TABLE Books 
MODIFY COLUMN Author VARCHAR(255);

-- Kiểm tra cấu trúc bảng
DESCRIBE Books;

-- 3. Làm sạch dữ liệu và reset Auto Increment
TRUNCATE TABLE Books;

-- Kiểm tra lại dữ liệu
SELECT * FROM Books;