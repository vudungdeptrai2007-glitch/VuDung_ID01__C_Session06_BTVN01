-- Dùng SUM(total_price) trong WHERE → sai
-- Vì WHERE chạy trước GROUP BY → không dùng được hàm tổng hợp

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0; 