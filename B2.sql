-- 1. Kiến trúc dữ liệu: "Derived Table" (Bảng dẫn xuất)
/*
   - Khái niệm: Derived Table là một bảng ảo được tạo ra từ kết quả của một câu lệnh SELECT lồng bên trong mệnh đề FROM. 
     Nó không tồn tại vật lý trong cơ sở dữ liệu mà chỉ tồn tại tạm thời trong quá trình thực thi truy vấn.
   
   - Tại sao bắt buộc phải có Alias (Bí danh): Chuẩn SQL bắt buộc mọi Derived Table phải có tên riêng (Alias) 
     để trình thông dịch có thể tham chiếu đến các cột của nó. Nếu không có tên, các mệnh đề bên ngoài (như SELECT SUM) 
     sẽ không biết phải lấy dữ liệu từ thực thể nào, dẫn đến lỗi "Every derived table must have its own alias".
*/

-- 2. Thực thi: Sửa lại câu lệnh đúng chuẩn ngữ pháp

SELECT SUM(vip_customers.total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_customers;

/* Ghi chú: "AS vip_customers" chính là bí danh đặt cho bảng dẫn xuất để vá lỗi Syntax.
*/