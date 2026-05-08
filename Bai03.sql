-- cơ chế 'Short-circuit' (Dừng sớm) của EXISTS hay where not exists như một cách quét thông tin nhanh chóng
-- xác định xem đã thực hện yêu cầu chưa, nếu có thì dừng hẵn, còn kh thì tiếp tục quét cho đến hết
-- Trong trường hợp này, hiệu năng của cơ chế sẽ nhanh hơn mà cho ra kết quả vẫn chính xác

select s.email
from student s
where not exists (
select 1 
from payments p
where p.student_id = s.student_id
and year(p.payment_date) = 2024
);