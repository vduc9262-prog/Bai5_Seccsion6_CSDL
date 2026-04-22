create database bai5;
use bai5;

-- Bẫy dữ liệu logic (NOT IN vs NULL):
-- Nếu bạn dùng WHERE room_id NOT IN (SELECT room_id FROM Bookings),
-- hệ thống có nguy cơ trả về 0 kết quả nếu bảng Bookings có chứa NULL.

-- Phân tích:
-- WHERE không lấy giá trị TRUE/FALSE mà còn có UNKNOWN
-- So sánh với NULL (room_id != NULL) luôn trả về UNKNOWN
-- => Toàn bộ điều kiện sai => trả về 0 dòng

-- Giải pháp an toàn: dùng LEFT JOIN

SELECT
e.room_id
FROM Rooms e
LEFT JOIN Bookings b
ON e.room_id = b.room_id
WHERE b.room_id IS NULL;