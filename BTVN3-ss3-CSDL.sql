-- BTVN3
/*
1. Phân tích 
- Input: Các cột cần quét để lọc: City (Hà Nội), LastPurchaseDate (Trước 01/04/2026), Email (Không được NULL), Status (Không được Locked).
- Output: Chỉ bao gồm 2 cột: FullName và Email.
- Việc sử dụng SELECT* sẽ khiến hệ thống phải vận chuyển một lượng dữ liệu thừa khổng lồ, dẫn đến tràn bộ nhớ, tốc độ xử lý chậm không được tối ưu.
2. Thiết kế giải pháp
- Lọc thời gian: LastPurchaseDate < '2026-04-01'
- Lọc Email (Bẫy NULL): Email NOT NULL. Trong MySQL, cột NULL không chiếm không gian nhưng sẽ gây lỗi khi truyền vào các hàm gửi mail tự động.
- Lọc Trạng thái (Bẫy Locked): Status != 'Locked'
*/

SELECT 
	FullName, 
    Email
FROM CUSTOMERS
WHERE 
    City = 'Hà Nội'
    AND LastPurchaseDate < '2026-04-01'
    AND Email IS NOT NULL
    AND Status != 'Locked';