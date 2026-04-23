CREATE DATABASE ex3_ss03;
USE ex3_ss03;
-- 1. Tạo bảng khách hàng với hàng chục cột (mô phỏng bảng lớn)
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE,
    Status VARCHAR(20),   
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;



INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status) 
VALUES
('Nguyễn Văn A', 'a@gmail.com', 'Hà Nội', '2025-05-20', 'Active'), 
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'),  
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),              
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'),
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active');  
SELECT FullName, Email
FROM CUSTOMERS
WHERE Email IS NOT NULL
AND Status IN ('Active');
-- Bước 1 (FROM CUSTOMERS): Nhảy vào bảng khách hàng để kiểm tra dữ liệu.

-- Bước 2 (WHERE): Bắt đầu cầm từng dòng lên để soi điều kiện:

-- 1: Email có NULL không? Không. Status có là 'Active' không? Có ('Active'). -> Giữ lại.

-- 2: Email có NULL không? Có. -> Vứt bỏ ngay (Không cần check Status nữa).

-- 3: Email không NULL. Nhưng Status là 'Locked' (không nằm trong tập hợp 'Active'). -> Vứt bỏ.

-- Bước 3 (SELECT FullName, Email): Chỉ lấy đúng 2 cột Tên và Email của những dòng đã vượt qua vòng gửi xe ở Bước 2.