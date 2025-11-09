CREATE TABLE Department (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE Employee (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100),
    department_id INT,
    salary NUMERIC(10,2)
);
-- Thêm phòng ban
INSERT INTO Department (name) VALUES
('IT'),
('Kế toán'),
('Marketing'),
('Nhân sự'),
('Kinh doanh');

-- Thêm nhân viên
INSERT INTO Employee (full_name, department_id, salary) VALUES
('Nguyễn Văn An', 1, 15000000),
('Trần Thị Bình', 1, 18000000),
('Lê Văn Cường', 1, 20000000),
('Phạm Thị Dung', 2, 12000000),
('Hoàng Văn Em', 2, 14000000),
('Võ Thị Lan', 3, 11000000),
('Đỗ Văn Nam', 3, 13000000),
('Bùi Thị Oanh', 3, 12500000),
('Trịnh Văn Phong', 3, 14500000),
('Lý Thị Quỳnh', 4, 10000000),
('Phan Văn Sơn', 4, 11500000),
('Đặng Thị Tâm', 4, 13000000);
--1.Liệt kê danh sách nhân viên cùng tên phòng ban của họ (INNER JOIN)
Select d.name as phong_ban, e.full_name 
from department as d join employee as e on d.id= e.department_id;
--2.Tính lương trung bình của từng phòng ban, hiển thị:
--department_name
--avg_salary
Select avg(salary) as luong_trung_binh, d.name as phong_ban
from department as d join employee as e on d.id= e.department_id
group by d.name
order by avg(salary) desc;
--3. Hiển thị các phòng ban có lương trung bình > 10 triệu (HAVING)
Select avg(salary) as luong_trung_binh, d.name as phong_ban
from department as d join employee as e on d.id= e.department_id
group by d.name
having avg(salary) >10000000
order by avg(salary) desc;
--4. Liệt kê phòng ban không có nhân viên nào (LEFT JOIN + WHERE employee.id IS NULL)
SELECT 
    d.id,
    d.name AS department_name
FROM Department d
LEFT JOIN Employee e ON d.id = e.department_id
WHERE e.id IS NULL;