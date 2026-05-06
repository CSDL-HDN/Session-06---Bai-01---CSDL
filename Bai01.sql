CREATE DATABASE ss06_bai01;
USE ss06_bai01;

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    city VARCHAR(50),
    total_price DECIMAL(10, 2),
    status VARCHAR(20)
);

INSERT INTO Bookings (booking_id, city, total_price, status) VALUES
(1, 'Da Nang', 2000000, 'COMPLETED'),
(2, 'Da Nang', 3000000, 'COMPLETED'),
(3, 'Nha Trang', 1500000, 'COMPLETED'),
(4, 'Nha Trang', 1500000, 'COMPLETED'),
(5, 'Da Nang', 1000000, 'CANCELLED'), -- Case này phải bị loại vì status
(6, 'Hue', 0, 'COMPLETED'),          -- Case này phải bị loại vì doanh thu = 0
(7, 'Hue', -500000, 'COMPLETED');    -- Case này phải bị loại vì doanh thu < 0


-- Đây là lỗi ở thứ tự thực thi của câu lệnh SQL. where sẽ lọc dữ liệu thô, nhưng lúc này máy tính chưa biết sum là bao nhiêu vì nhóm lệnh select chưa chạy.
SELECT city, SUM (total_price) AS revenue
FROM Bookings 
WHERE status = 'COMPLETED' AND SUM (total_price) >0
GROUP BY city;

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'  
GROUP BY city
HAVING revenue > 0;