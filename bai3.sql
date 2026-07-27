-- ===================================================
-- BÀI 3: TRUY VẤN DỮ LIỆU VỚI BỘ LỌC NÂNG CAO
-- ===================================================

USE LibraryDB;

-- Thêm dữ liệu mẫu để test
INSERT INTO Books (Title, Author, PublishedYear) 
VALUES 
    ('Lập trình Python nâng cao', 'Le Van C', 2024),
    ('Co so du lieu MySQL', 'Nguyen Van A', 2018);

-- 1. Sách xuất bản sau năm 2020
SELECT * 
FROM Books 
WHERE PublishedYear > 2020;

-- 2. Tác giả 'Nguyen Van A' HOẶC tiêu đề bắt đầu bằng 'Lập trình'
SELECT * 
FROM Books 
WHERE Author = 'Nguyen Van A' 
   OR Title LIKE 'Lập trình%';

-- 3. Sắp xếp giảm dần theo năm, tăng dần theo tiêu đề, lấy 2 bản ghi đầu
SELECT * 
FROM Books 
ORDER BY PublishedYear DESC, Title ASC 
LIMIT 2;