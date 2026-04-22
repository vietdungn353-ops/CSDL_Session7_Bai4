/*
	- Trong SQL, có 3 trạng thái của 1 điều kiện: TRUE, FALSE, UNKNOWN
    - Trong câu lệnh WHERE sẽ lấy những kết quả trả về TRUE và bỏ kết quả trả về FALSE hoặc UNKNOWN
    -> nó khiến khi so sánh kết quả với trường hợp NULL đề trả về UNKNOWN và bị WHERE bỏ qua
    - Cách sửa: thêm điều kiện WHERE để loại bỏ các giá trị NULL được trả về từ SELECT bên trong
*/

select*
from Courses
where id not in (
	select course_id 
    from Enrollment
    where course_id is not null
);