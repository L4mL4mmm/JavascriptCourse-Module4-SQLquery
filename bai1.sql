-- ===================================================
-- BÀI 1: KHỞI TẠO DATABASE VÀ CẤU TRÚC BẢNG
-- ===================================================

-- 1. Tạo Database LibraryDB
CREATE DATABASE IF NOT EXISTS LibraryDB;
USE LibraryDB;

-- 2. Tạo bảng Books
CREATE TABLE IF NOT EXISTS Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(255) NOT NULL,
    Author VARCHAR(100),
    PublishedYear INT
);