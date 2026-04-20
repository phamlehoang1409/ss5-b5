/*
1. Giải pháp kiến trúc: Từ khóa CASE WHEN
Để chủ động rẽ nhánh logic và tự tạo ra cột ảo trong quá trình truy vấn, chúng ta sử dụng biểu thức CASE
Bản chất: CASE cho phép bạn kiểm tra các điều kiện và trả về giá trị tương ứng
Cột ảo Xep_Hang: Cột này không hề tồn tại trong bảng vật lý dưới máy tính
Điều này giúp giữ cho cấu trúc bảng gốc gọn nhẹ nhưng vẫn đáp ứng được nhu cầu đa dạng của Marketing
2. Xử lý ngoại lệ: Bẫy dữ liệu NULL
Trong SQL, NULL không phải là số 0, nó là "không có giá trị". Nếu bạn thực hiện phép so sánh NULL > 500, kết quả sẽ không phải là Đúng hay Sai, mà là UNKNOWN
Luồng xử lý dữ liệu NULL của mình:
Chúng ta sẽ sử dụng hàm COALESCE hoặc xử lý trực tiếp trong CASE
Logic: Nếu total_orders bị NULL, chúng ta coi như khách hàng đó có 0 đơn hàng và gán nhãn là Bạc
Việc này giúp báo cáo không bị lỗi và khách hàng mới không bị bỏ sót hoặc gán nhãn sai thành Kim Cương
*/

use session5;
SELECT 
    user_name AS Ten_Khach_Hang,
    CASE 
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders >= 100 AND total_orders <= 500 THEN 'Vàng'
        WHEN total_orders < 100 OR total_orders IS NULL THEN 'Bạc'
        ELSE 'Bạc'
    END AS Xep_Hang
FROM Users;