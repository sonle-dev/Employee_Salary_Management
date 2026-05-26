CREATE DATABASE EmployeeDB;
CREATE SCHEMA company;
SET search_path TO company;

CREATE TABLE employees
(
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    position VARCHAR(50) NOT NULL,
    salary DECIMAL(12,2) NOT NULL,
    bonus DECIMAL (12,2),
    join_year INT NOT NULL,

    CONSTRAINT chk_employee_salary CHECK(salary >= 0),
    CONSTRAINT chk_employess_bonus CHECK(bonus IS NULL OR bonus >=0 ),
    CONSTRAINT chk_employess_join_year CHECK(join_year >= 1900)
);

INSERT INTO employees
(full_name, department, position, salary, bonus, join_year)
VALUES
('Nguyễn Văn Huy','IT', 'Developer',18000000,1000000,2021),
('Trần Thị Mai','HR','Recruiter', 12000000, NULL, 2022),
('Lê Quốc Trung', 'IT','Developer', 15000000, 800000, 2023),
('Nguyễn văn Huy','IT', 'Developer', 18000000, 1000000, 2021),
('Phạm Ngọc Hân', 'Finance', 'Accountant', 14000000, NULL, 2019),
('Bùi Ngọc Lan', 'HR', 'HR Manager', 20000000, 3000000, 2018),
('Đặng Hữu Tài', 'IT', 'Developer', 17000000,NULL,2022);

DELETE FROM employees
WHERE id NOT IN
(
    SELECT MIN(id)
    FROM employees
    GROUP BY full_name, department, position
);

UPDATE employees
SET salary = salary * 1.10
WHERE department = 'IT' AND salary < 18000000;

UPDATE employees
SET bonus = 500000
WHERE bonus IS NULL;


SELECT
    id,
    full_name,
    department,
    position,
    salary,
    bonus,
    join_year,
    salary + bonus AS total_income
FROM employees
WHERE department IN ('IT', 'HR')
  AND join_year > 2020
  AND salary + bonus > 15000000
ORDER BY total_income DESC
LIMIT 3;


SELECT
    id,
    full_name,
    department,
    position,
    salary,
    bonus,
    join_year
FROM employees
WHERE full_name ILIKE 'Nguyễn%' OR full_name ILIKE '%Hân';

SELECT DISTINCT
    department
FROM employees
WHERE bonus IS NOT NULL;

SELECT
    id,
    full_name,
    department,
    position,
    salary,
    bonus,
    join_year
FROM employees
WHERE join_year BETWEEN 2019 AND 2022;

