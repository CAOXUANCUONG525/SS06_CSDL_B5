/*
Bẫy dữ liệu logic (NOT IN vs NULL): Nếu bạn dùng cấu trúc WHERE room_id NOT IN (SELECT room_id FROM Bookings), hệ thống có nguy cơ trả về 0 kết quả nếu trong bảng Bookings có chứa dù chỉ 1 bản ghi có room_id bị NULL. Hãy giải thích ngắn gọn bằng toán học tại sao lại có thảm họa này.
=>Trong SQL, mọi so sánh với NULL không cho ra TRUE, mà cho ra trạng thái “không xác định” (UNKNOWN).Vì vậy, khi NOT IN gặp NULL, toàn bộ điều kiện không bao giờ đạt TRUE.Mà trong mệnh đề WHERE, chỉ những điều kiện TRUE mới được giữ lại,kết quả bị loại hết → trả về 0 dòng.
*/

/*
Cách sửa: loại các room_id bị null
*/

SELECT r.room_id, r.room_name
FROM Rooms r
LEFT JOIN Bookings b
    ON r.room_id = b.room_id
WHERE b.room_id IS NULL;