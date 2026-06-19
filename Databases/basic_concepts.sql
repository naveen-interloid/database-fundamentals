CREATE Database library;
USE library;

CREATE TABLE books(
	id int,
	title varchar(30),
	author varchar(50)
);


insert INTO books values (1,"Atomic Habits","James Clear");
insert INTO books values (2,"Ikigai","Francesc Miralles");
insert INTO books values (3,"The Psychology of Money","Morgan Housel");

SELECT * FROM books

SELECT * FROM books ORDER BY title DESC;

SELECT * FROM books WHERE id > 1 LIMIT 2;

insert INTO books values (4,"The Psychology of Money","Morgan Housel");

UPDATE books set author="James Clear updated" where id = 1;

Delete from books where id = 4;


CREATE TABLE employees (
    emp_id INT,
    emp_name VARCHAR(50),
    dept_name VARCHAR(50),
    salary INT
);


INSERT INTO employees VALUES
(1,'Ravi','IT',50000),
(2,'Arun','IT',60000),
(3,'Priya','HR',40000),
(4,'Kumar','HR',45000),
(5,'John','Finance',70000);

SELECT  * FROM employees;

SELECT max(salary) from employees;

with newtable as (select dept_name,count(*) from employees group by dept_name),  select * from newtable;

CREATE TABLE normalforms(
	student_id smallint PRIMARY KEY AUTO_INCREMENT,
	student_name varchar(30),
	skills varchar(50)
);

insert INTO normalforms (student_name,skills) values ("Naveen","MySQL, Python"),
						 ("Guru","Java, React");

SELECT * FROM normalforms;

CREATE table students(
	student_id smallint PRIMARY KEY AUTO_INCREMENT,
	student_name varchar(30)
	);
		
	
CREATE table student_skills(
	student_id smallint,
	skills varchar(50),
	Primary KEY (student_id,skills),
	Foreign Key (student_id) REFERENCES students(student_id)
);

select * from students;
select * from student_skills;


CREATE PROCEDURE get_students(
	IN sid smallint,
	OUT stud varchar(50)
	)
BEGIN
	SELECT emp_name INTO stud FROM employees where emp_id = sid;
END 

call get_students(1, @student_name);

SELECT @student_name;

CREATE TABLE student_marks (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(30),
    course VARCHAR(20),
    marks INT
);

INSERT INTO student_marks VALUES
(1,'Naveen','AI',95),
(2,'Guru','AI',85),
(3,'Raja','AI',85),
(4,'Gowri','Web',90),
(5,'Amana','Web',80),
(6,'Sedhu','Web',70);

select * from student_marks;

select student_name , marks ,row_number() over(order by marks desc)as num_row from student_marks;

select student_name , marks , rank() over(order by marks desc ) as ranks from student_marks;

select student_name , marks , dense_rank() over(order by marks desc ) as dense_ranks from student_marks;

select student_name ,course, marks , dense_rank() over(PARTITION by course order by marks desc ) as part_ranks from student_marks;


select student_name , marks , lag(marks) over(order by marks desc ) as lag_ranks from student_marks;

select student_name , marks , lead(marks) over(order by marks desc ) as lead_ranks from student_marks;



CREATE table jstable (
	student_id INT PRIMARY KEY,
    student_name VARCHAR(30),
    profile JSON
);

INSERT INTO jstable(student_id,student_name,profile) values 
	(
		2,
		'Naveen',
		'{
			"age":24,
			"city":"Erode",
			"games":["pubg","chess"]
		}'
	);

SELECT * FROM jstable;

SELECT
    JSON_EXTRACT(profile, '$.games')
FROM jstable;


SELECT profile->>'$.games[1]'FROM jstable where student_id =2;


