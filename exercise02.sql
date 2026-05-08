/*
Derived Table là gì: Là một bảng tạm thời được hình thành từ kết quả của một truy vấn con (subquery) nằm trong mệnh đề FROM.
Tại sao bắt buộc có Alias: Chuẩn SQL yêu cầu mọi nguồn dữ liệu trong FROM phải có một cái tên (định danh) để hệ quản trị cơ sở dữ liệu có thể tham chiếu, truy xuất các
cột và quản lý vùng nhớ cho bảng tạm đó một cách chính xác.
*/
-- thực thi lại code:
SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS subquery; 
