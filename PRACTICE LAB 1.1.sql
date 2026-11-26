create database class;
use class;

CREATE TABLE dept (
  dept_id INT PRIMARY KEY,
  dept_name VARCHAR(30),
  location VARCHAR(30)
);
INSERT INTO dept VALUES
(10,'HR','Pune'),(20,'IT','Mumbai'),
(30,'Sales','Delhi'),(40,'Finance','Chennai');
select * from dept;

CREATE TABLE project (
  proj_id INT PRIMARY KEY,
  proj_name VARCHAR(40),
  dept_id INT,
  lead_emp_id INT,
  budget INT
);
INSERT INTO project VALUES
(1,'Website Revamp',20,101,500000),
(2,'Payroll System',10,102,300000),
(3,'CRM Rollout',30,103,800000),
(4,'Audit Automation',40,104,450000),
(5,'Mobile App',20,105,900000),
(6,'Hiring Portal',10,102,250000);
select * from project;

CREATE TABLE course (
  course_id INT PRIMARY KEY,
  course_name VARCHAR(30),
  fee INT,
  duration_months INT
);
INSERT INTO course VALUES
(1,'SQL',8000,2),(2,'Excel',5000,1),
(3,'Power BI',12000,3),(4,'Python',15000,4),
(5,'Statistics',9000,3);
select * from course;

CREATE TABLE enrollment (
  enroll_id INT PRIMARY KEY,
  student_id INT,
  course_id INT,
  marks INT
);
INSERT INTO enrollment VALUES
(1,1,1,78),(2,1,3,85),(3,2,1,64),(4,2,2,90),
(5,3,4,72),(6,3,1,88),(7,4,3,55),(8,5,5,81),
(9,5,4,93),(10,6,2,67);
select * from enrollment;

-- 1. Display all courses with their fee.
select course_name,fee from course;

-- 2.Show the names of courses whose fee is greater than 8000.
select * from course 
where fee>8000;

-- 3.List the projects of department 20.
select * from project
where dept_id =20;

-- 4.Display the projects whose budget is between 300000 and 600000.
select * from project
where budget between 300000 and 600000;

select * from project 
where budget>=300000 and budget<=600000;

-- 5.Show the distinct dept_id values from the project table.
select distinct dept_id from project;

-- 6. Display all courses sorted by fee from highest to lowest.
select * from course 
order by fee desc;

-- 7. Show the projects sorted by proj_name in alphabetical order.
select * from project
order by proj_name asc;

-- 8. Display the top 3 highest-budget projects.
select * from project
order by budget desc limit 3;

-- 9. Show the 2 lowest-fee courses.
select * from course
order by fee asc limit 2;

-- 10. List the projects whose name starts with 'M' or ends with 'System'.
select * from project
where proj_name like "M%" or proj_name like "%System";

-- 11. Display the courses with ID 1, 3 or 5 (use IN).
select * from course
where course_id in(1,3,5);

-- 12. Show enrollment records where marks are above 70 and the course is not 1 (use AND and NOT).
select * from enrollment
where course_id !=1 and marks>70;

-- 13. Find the total number of enrollments, the highest marks, the lowest marks and the average marks.
select count(enroll_id),max(marks),min(marks),avg(marks) from enrollment;

-- 14. Find the total, minimum and maximum project budget.
select sum(budget) as total_budget,
min(budget) as minimum_budget,
max(budget) as maximum_budget from project;

-- 15. Find the number of projects in each department.
select dept_id,count(proj_id) from project
group by dept_id;

-- 16. Show the average marks for each course.
select course_id,avg(marks) from enrollment
group by course_id;

-- 17. Find the total budget of projects for each department.
select dept_id,sum(budget) from project
group by dept_id;

-- 18. Show the departments that have more than one project.
select dept_id,count(*) from project
group by dept_id
having count(*)>1;

-- 19. Display the courses whose average marks are above 75.
select course_id,avg(marks) from enrollment
group by course_id
having avg(marks)>75;

-- 20. For enrollments with marks above 60, show the number of enrollments and
-- average marks per course. Keep only courses with 2 or more enrollments and sort by average marks in descending order.
select course_id,count(*),avg(marks) from enrollment
where marks>60
group by course_id
having count(*)>=2
order by avg(marks) desc;