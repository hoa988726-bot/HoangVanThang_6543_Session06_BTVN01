create database ss6;
use ss6;

-- đoạn SQL đó bị từ chối vì đang dùng dữ liệu chưa tồn tại tại thời điểm nó được gọi.
--  SQL chuẩn : 

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;