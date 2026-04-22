-- 1. Tạo database
CREATE DATABASE IF NOT EXISTS student_management;

-- 2. Chọn database
USE student_management;

-- 3. Xóa bảng cũ nếu có 
DROP TABLE IF EXISTS Payments;

-- 4. Tạo bảng Payments
CREATE TABLE Payments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    amount INT
);

-- 5. Thêm dữ liệu mẫu
INSERT INTO Payments (student_id, amount) VALUES
(1, 5000000),
(1, 6000000),  
(2, 3000000),
(2, 2000000),   
(3, 7000000),
(3, 5000000),   
(4, 1000000);   

SELECT SUM(total_spent) AS tong_tien_vip
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS t;