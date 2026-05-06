CREATE DATABASE Marketing_Report;

USE Marketing_Report;

CREATE TABLE Bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    city VARCHAR(50),
    total_price DECIMAL(15, 2),
    status VARCHAR(20)
);

INSERT INTO Bookings (city, total_price, status) VALUES 
('Đà Nẵng', 5000000000, 'COMPLETED'),
('Đà Nẵng', 1500000, 'COMPLETED'),
('Nha Trang', 3000000000, 'COMPLETED'), 
('Hồ Chí Minh', 7000000, 'COMPLETED'),
('Hà Nội', 0, 'COMPLETED'),             
('Cần Thơ', 2000000, 'CANCELLED'),      
('Nha Trang', 500000, 'PENDING');      

-- Chưa sửa 
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED' AND SUM(total_price) > 0
GROUP BY city;

-- Đã sửa lại 
SELECT 
    city, 
    SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;

/*
Dưới góc độ Execution Order (Thứ tự thực thi), SQL không chạy từ trên xuống dưới (từ SELECT đến GROUP BY)

*/