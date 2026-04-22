-- Lý do NOT IN thất bại:
-- Vấn đề bộ nhớ: not in sẽ yêu cầu nạp danh sách student_id từ bảng Payment -> quá nhiều dữ liệu thì sẽ tốn RAM
-- Logic giá trị null:Nếu danh sách của not in chứa chỉ cần 1 gái trị null -> trả về rỗng
-- Chi phí so sánh :not in thì so sách giá trị còn Exists thì kiểm tra sự tồn tại -> làm nhiều dữ liệu thì exists luôn nhanh hơn 

-- Thực thi câu lệnh:
SELECT s.email
FROM Students AS s
WHERE NOT EXISTS (
    SELECT 1 
    FROM Payments AS p 
    WHERE p.student_id = s.id 
      AND p.payment_date >= '2024-01-01' 
      AND p.payment_date <= '2024-12-31'
);
