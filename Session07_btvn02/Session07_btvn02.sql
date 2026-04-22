/*
	SELECT SUM(total_spent)
		FROM (
			SELECT student_id, SUM(amount) as total_spent
			FROM Payments
			GROUP BY student_id
			HAVING SUM(amount) > 10000000
		);
· Nỗi đau: Câu lệnh này cực kỳ logic nhưng MySQL nhất quyết văng lỗi Syntax: "Every derived table must have its own alias".
- Giải quyết của em: 
code là tìm những sinh viên có tổng só dư hơn 10000000
Thì nó trả về 1 bảng mới và khi chạy nó báo lỗi là bảng mới chưa được AS tên mới vậy nên cho AS sau FROM.
*/
-- Sửa
SELECT SUM(total_spent)
		FROM (
			SELECT student_id, SUM(amount) as total_spent
            FROM Payments
            GROUP BY student_id
            HAVING SUM(amount) > 10000000
        ) AS newtable;