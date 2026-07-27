-- ===================================================
-- BÀI 2: THAO TÁC DỮ LIỆU CƠ BẢN VỚI DML
-- ===================================================

USE LibraryDB;

-- 1. Thêm đồng thời 3 dòng dữ liệu mới
INSERT INTO Books (Title, Author, PublishedYear) 
VALUES 
    ('Lập trình C++ cơ bản', 'Nguyen Van A', 2019),
    ('Lập trình Web với Node.js', 'Tran Van B', 2022),
    ('Cấu trúc dữ liệu và giải thuật', 'Nguyen Van A', 2021);

-- Kiểm tra dữ liệu ban đầu
SELECT * FROM Books;

-- 2. Cập nhật năm xuất bản của sách có BookID = 1
UPDATE Books 
SET PublishedYear = 2023 
WHERE BookID = 1;

-- Kiểm tra lại dữ liệu
SELECT * FROM Books;

-- 3. Xóa sách có BookID = 3
DELETE FROM Books 
WHERE BookID = 3;

-- Kiểm tra lại dữ liệu
SELECT * FROM Books;