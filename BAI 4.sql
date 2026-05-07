-- Khi có NULL xuất hiện trong subquery của NOT IN, biểu thức course_id NOT IN (1, 2, NULL) sẽ được đánh giá là UNKNOWN (không phải TRUE hay FALSE).
-- Để code sống sót qua được các đợt rác dữ liệu NULL sau này, phải vá một mệnh đề WHERE vào ngay bên trong Subquery

SELECT * FROM Courses c
WHERE NOT EXISTS (SELECT 1 FROM Enrollment e WHERE c.id = e.course_id)