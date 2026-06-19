CREATE Database college_management;
use college_management;

CREATE TABLE students (
	student_id int PRIMARY KEY AUTO_INCREMENT,
	student_name varchar(20) not NULL ,
	email varchar(30) UNIQUE ,
	city varchar(20) default 'Gobi'
);

insert into students (student_name,email,city) values ('Naveen','naveen@gmail.com','Erode');
insert into students (student_name,email,city) values ('Amana','amana@gmail.com','srilanka');
insert into students (student_name,email,city) values ('Guru','guru@gmail.com','CB');
insert into students (student_name,email,city) values ('Gowri','gowri@gmail.com','CB');
insert into students (student_name,email,city) values ('Raja','raja@gmail.com','Theni');
insert into students (student_name,email,city) values ('sedhu','sedhu@gmail.com','Sakth');
insert into students (student_name,email,city) values ('rudhuran','rudhuran@gmail.com','Sakthi');

CREATE TABLE courses (
	course_id int PRIMARY KEY AUTO_INCREMENT,
	course_name varchar(20) not NULL ,
	fees int check(fees > 0)
);

insert into courses (course_name,fees) values ('AI Engineer',150000);
insert into courses (course_name,fees) values ('Full stack',50000);
insert into courses (course_name,fees) values ('Data Engineer',100000);
insert into courses (course_name,fees) values ('Data Analyst',90000);
insert into courses (course_name,fees) values ('Embedded',40000);
insert into courses (course_name,fees) values ('BPO',20000);


CREATE TABLE enrollments (
	enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
	student_id int,
	course_id int,
	enrollment_date DATE,
	
	Foreign Key (student_id) REFERENCES students(student_id),
	FOREIGN KEY (course_id)  REFERENCES courses(course_id),
	
	unique (student_id,course_id)
	
);

INSERT INTO enrollments (student_id, course_id, enrollment_date) VALUES(1, 1, '2026-06-01'),
(1, 2, '2026-06-01'),
(2, 1, '2026-06-02'),
(2, 3, '2026-06-02'),
(3, 3, '2026-06-03'),
(3, 4, '2026-06-03'),
(4, 2, '2026-06-04'),
(5, 5, '2026-06-05'),
(5, 6, '2026-06-05'),
(6, 1, '2026-06-06'),
(7, 4, '2026-06-07'),
(7, 5, '2026-06-07');


SELECT * FROM students where BINARY student_name like 'R%';

select * from students s join students s1 on s.student_id = s1.student_id;

SELECT * FROM courses;

SELECT * FROM enrollments;


-- Show students from CB

SELECT * FROM students where city = 'CB';


-- Show courses with fees greater than 5000.

SELECT * FROM courses where fees > 50000;

-- Show students whose name starts with 'a'.

SELECT * FROM students where student_name Like 'a%';


-- Show students ordered by name descending.

SELECT * FROM students ORDER BY student_name DESC;

-- Show first 3 students.

SELECT * FROM students LIMIT 3 OFFSET 3;

-- Aggregate Functions
-- Count total students.
SELECT count(student_id)AS 'Total Students' FROM students;

-- Count total courses.
SELECT count(course_id) as 'Total Courses' FROM courses;

-- Find maximum course fee.
SELECT max(fees) AS 'Maximum fees' FROM courses;

-- Find minimum course fee.
SELECT min(fees) AS 'Minimum fees' FROM courses;


-- Find average course fee.
SELECT avg(fees) AS 'Average fees' FROM courses;

-- Count students enrolled in each course.
select course_name , count(*) as 'Enrolled' from courses GROUP BY course_name;

-- Count courses taken by each student.

CREATE OR REPLACE view myview as SELECT s.*, c.course_name  FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER join courses c ON s.student_id = c.course_id;


EXPLAIN FORMAT=JSON select * from myview;


select user,host from mysql.user;



SELECT * FROM students;

SELECT * FROM courses;

SELECT * FROM enrollments;


-- show studentname, coursename

select s.student_name , c.course_name , e.enrollment_date  from students s inner join enrollments e on e.student_id = s.student_id
inner join courses c on e.course_id = c.course_id;


-- student_name
-- course_name
-- enrollment_date

CREATE Database college_management;
use college_management;

CREATE TABLE students (
	student_id int PRIMARY KEY AUTO_INCREMENT,
	student_name varchar(20) not NULL ,
	email varchar(30) UNIQUE ,
	city varchar(20) default 'Gobi'
);

insert into students (student_name,email,city) values ('Naveen','naveen@gmail.com','Erode');
insert into students (student_name,email,city) values ('Amana','amana@gmail.com','srilanka');
insert into students (student_name,email,city) values ('Guru','guru@gmail.com','CB');
insert into students (student_name,email,city) values ('Gowri','gowri@gmail.com','CB');
insert into students (student_name,email,city) values ('Raja','raja@gmail.com','Theni');
insert into students (student_name,email,city) values ('sedhu','sedhu@gmail.com','Sakth');
insert into students (student_name,email,city) values ('rudhuran','rudhuran@gmail.com','Sakthi');

CREATE TABLE courses (
	course_id int PRIMARY KEY AUTO_INCREMENT,
	course_name varchar(20) not NULL ,
	fees int check(fees > 0)
);

insert into courses (course_name,fees) values ('AI Engineer',150000);
insert into courses (course_name,fees) values ('Full stack',50000);
insert into courses (course_name,fees) values ('Data Engineer',100000);
insert into courses (course_name,fees) values ('Data Analyst',90000);
insert into courses (course_name,fees) values ('Embedded',40000);
insert into courses (course_name,fees) values ('BPO',20000);


CREATE TABLE enrollments (
	enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
	student_id int,
	course_id int,
	enrollment_date DATE,
	
	Foreign Key (student_id) REFERENCES students(student_id),
	FOREIGN KEY (course_id)  REFERENCES courses(course_id),
	
	unique (student_id,course_id)
	
);

INSERT INTO enrollments (student_id, course_id, enrollment_date) VALUES(1, 1, '2026-06-01'),
(1, 2, '2026-06-01'),
(2, 1, '2026-06-02'),
(2, 3, '2026-06-02'),
(3, 3, '2026-06-03'),
(3, 4, '2026-06-03'),
(4, 2, '2026-06-04'),
(5, 5, '2026-06-05'),
(5, 6, '2026-06-05'),
(6, 1, '2026-06-06'),
(7, 4, '2026-06-07'),
(7, 5, '2026-06-07');


SELECT * FROM students where BINARY student_name like 'R%';

select * from students s join students s1 on s.student_id = s1.student_id;

SELECT * FROM courses;

SELECT * FROM enrollments;


-- Show students from CB

SELECT * FROM students where city = 'CB';


-- Show courses with fees greater than 5000.

SELECT * FROM courses where fees > 50000;

-- Show students whose name starts with 'a'.

SELECT * FROM students where student_name Like 'a%';


-- Show students ordered by name descending.

SELECT * FROM students ORDER BY student_name DESC;

-- Show first 3 students.

SELECT * FROM students LIMIT 3 OFFSET 3;

-- Aggregate Functions
-- Count total students.
SELECT count(student_id)AS 'Total Students' FROM students;

-- Count total courses.
SELECT count(course_id) as 'Total Courses' FROM courses;

-- Find maximum course fee.
SELECT max(fees) AS 'Maximum fees' FROM courses;

-- Find minimum course fee.
SELECT min(fees) AS 'Minimum fees' FROM courses;


-- Find average course fee.
SELECT avg(fees) AS 'Average fees' FROM courses;

-- Count students enrolled in each course.
select course_name , count(*) as 'Enrolled' from courses GROUP BY course_name;

-- Count courses taken by each student.

CREATE OR REPLACE view myview as SELECT s.*, c.course_name  FROM students s
INNER JOIN enrollments e
    ON s.student_id = e.student_id
INNER join courses c ON s.student_id = c.course_id;


EXPLAIN FORMAT=JSON select * from myview;


select user,host from mysql.user;



SELECT * FROM students;

SELECT * FROM courses;

SELECT * FROM enrollments;


-- show studentname, coursename

select s.student_name , c.course_name , e.enrollment_date  from students s inner join enrollments e on e.student_id = s.student_id
inner join courses c on e.course_id = c.course_id;


-- student_name
-- course_name
-- enrollment_date

