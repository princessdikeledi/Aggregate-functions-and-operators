create or replace Table students as
select col1 as student_id, col2 as first_name, col3 as age, col4 as department
from values
(1, 'Alice', '20', 'IT'),
(2, 'Bob', '22', 'HR'),
(3, 'Charlie', '21', 'IT'),
(4, 'Diana', '23', 'Finance'),
(5, 'Eve', '22', 'HR');

select * 
from students;

select distinct(department)
from students;

select department,
avg(age) as avg_age
from students
group by department;

SELECT department, COUNT(*) AS student_count
FROM students
GROUP BY department
HAVING COUNT(*) > 1;

SELECT student_id,
       first_name,
       age,
       department
FROM students
WHERE age BETWEEN 21 AND 23;

SELECT student_id,
       first_name,
       age,
       department
FROM students
WHERE department = 'IT' or department = 'HR' AND age >21;


create or replace Table courses as
select col1 as course_id, col2 as course_name, col3 as department, col4 as credits
from values
(101, 'SQL basics', 'IT', '3'),
(102, 'Python', 'IT', '4'),
(103, 'Data science', 'IT', '4'),
(104, 'Excel', 'Finance','2'),
(105, 'Statistics', 'HR', '3');

SELECT *
from courses;

SELECT department,
       SUM(credits) AS total_credits
FROM courses
GROUP BY department
HAVING SUM(credits) > 5;

SELECT *
FROM courses
WHERE credits != 4;

SELECT course_id,
       course_name,
       credits
FROM courses
ORDER BY credits DESC
LIMIT 3;


create or replace Table enrollments as
select col1 as enrollment_id, col2 as student_id, col3 as course_id, col4 as grade
from values
(1, ' 1', '101', '85'),
(2, '2', '102', '78'),
(3, '3', '103', '90'),
(4, '4', '104','88'),
(5, '5', '105', '82');

select *
from enrollments;

SELECT MAX(grade) AS max_grade,
       MIN(grade) AS min_grade,
       AVG(grade) AS avg_grade
FROM enrollments;

SELECT course_id,
       COUNT(*) AS enrollment_count
FROM enrollments
GROUP BY course_id;


create or replace Table salaries as
select col1 as employee_id, col2 as name, col3 as department, col4 as salary, col4 as bonus
from values
(1, ' Tom', 'IT', '60000', '5000'),
(2, 'Jerry', 'HR', '55000', '4000'),
(3, 'Spike', 'Finance', '70000', '6000'),
(4, 'Tyke', 'IT', '62000', '5500'),
(5, 'Butch', 'HR', '54000', '3500');

select *
from salaries;

SELECT department,
       SUM(salary) AS total_salary,
       SUM(bonus) AS total_bonus
       from salaries
       group by department;

select department,
avg(salary) as avg_salary
from salaries
group by department
having avg(salary) > 55000;

SELECT employee_id,
       name,
       salary,
       bonus,
       CAST(salary AS DECIMAL(10)) + CAST(bonus AS DECIMAL(10)) AS total_income
FROM salaries
WHERE CAST(bonus AS DECIMAL(10)) > 60000;


create or replace Table projects as
select col1 as project_id, col2 as project_name, col3 as department, col4 as budget
from values
(1, 'AI App', 'IT', '120000'),
(2, 'Payroll System', 'Finance', '80000'),
(3, 'Dashboard', 'IT', '150000'),
(4, 'Website', 'Marketing', '60000'),
(5, 'HR Portal', 'HR', '50000');

select *
from projects;

SELECT department ,
       SUM(budget) AS total_budget,
       avg(budget) as avg_budget
FROM projects
GROUP BY department
HAVING avg(budget) > 70000;


SELECT *
FROM projects
WHERE department != 'marketing' and budget BETWEEN 50000 AND 120000;
