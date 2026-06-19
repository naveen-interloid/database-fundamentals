/*=========================================================
                INITIAL SETUP
=========================================================*/
CREATE DATABASE mysql_test;
use mysql_test;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    joining_date DATE
);

INSERT INTO employees VALUES
(1,'John','IT',80000,'2022-01-10'),
(2,'Mary','HR',60000,'2021-06-15'),
(3,'David','IT',90000,'2020-02-20'),
(4,'Emma','Finance',75000,'2023-01-01'),
(5,'Robert','IT',85000,'2019-11-05');

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    order_date DATE,
    amount DECIMAL(10,2)
);

INSERT INTO orders VALUES
(101,'Alice','2025-01-01',100),
(102,'Alice','2025-01-05',200),
(103,'Alice','2025-01-10',300),
(104,'Bob','2025-01-03',150),
(105,'Bob','2025-01-08',250);

CREATE TABLE customers(
    customer_id INT,
    customer_name VARCHAR(50)
);

INSERT INTO customers VALUES
(1,'John'),
(2,'Mary'),
(3,'John'),
(4,'David'),
(5,'Mary');




SELECT * FROM employees;

SELECT * FROM orders;

SELECT * FROM customers;

/*=========================================================
                    QUESTIONS
=========================================================*/

--------------------------------------------------------
-- QUESTION 1
--------------------------------------------------------
-- Add an email column to employees table.
 
ALTER table employees  ADD (email varchar(30));



--------------------------------------------------------
-- QUESTION 2
--------------------------------------------------------
-- Update email address of employee_id = 1.

update employees set email='john@gmail.com' where employee_id = 1;


--------------------------------------------------------
-- QUESTION 3
--------------------------------------------------------
-- Give 10% salary increment to all IT employees.

update employees set 

--------------------------------------------------------
-- QUESTION 4
--------------------------------------------------------
-- Find employees earning more than the average salary.
-- Hint: Compare salary with AVG(salary).

select * from employees where salary > (select avg(salary) as average from employees);


--------------------------------------------------------
-- QUESTION 5
--------------------------------------------------------
-- Find the highest-paid employee in each department.


with high as (SELECT * ,row_number() over(partition by department order by salary desc) as high_pay from employees) 

SELECT * from high limit 3;


SELECT * ,row_number() over(partition by department order by salary desc) as high_pay from employees;

--------------------------------------------------------
-- QUESTION 6
--------------------------------------------------------
-- Find the top 2 highest-paid employees in each department.




--------------------------------------------------------
-- QUESTION 7
--------------------------------------------------------
-- Rank employees by salary within each department.

SELECT * ,rank() over(partition by department order by salary desc) as rank_emp from employees;


--------------------------------------------------------
-- QUESTION 8
--------------------------------------------------------
-- Assign dense rank to employees based on salary.

SELECT * ,dense_rank() over(partition by department order by salary desc) as dense_rank_emp  from employees;


--------------------------------------------------------
-- QUESTION 9
--------------------------------------------------------
-- Calculate running total of salaries ordered by joining date.
-- Hint: Use SUM() OVER(ORDER BY joining_date).

SELECT * from employees ;

SELECT * , SUM(salary) OVER(ORDER BY joining_date) as running_total from employees;


--------------------------------------------------------
-- QUESTION 10
--------------------------------------------------------
-- Show previous order amount for each customer.

SELECT * FROM orders;

SELECT * , LAG(amount) OVER(ORDER BY amount)as running_total from orders;


--------------------------------------------------------
-- QUESTION 11
--------------------------------------------------------
-- Show next order amount for each customer.

SELECT * , LEAD(amount) OVER(ORDER BY amount) as running_total from orders;

--------------------------------------------------------
-- QUESTION 12
--------------------------------------------------------
-- Find customers whose total purchase amount exceeds 300.

SELECT * FROM orders where amount >= 300;


-- --------------------------------------------------------
-- QUESTION 13
-- --------------------------------------------------------
-- Find duplicate customer names.

SELECT * FROM customers;

SELECT count(customer_name) from customers;
SELECT * ,dense_rank() over(partition by department order by salary desc) as dense_rank_emp  from employees;


--------------------------------------------------------
-- QUESTION 14
--------------------------------------------------------
-- Find the second highest salary.

SELECT * ,row_number() over(partition by department order by salary desc) as second_highest from employees ;

--------------------------------------------------------
-- QUESTION 15
--------------------------------------------------------
-- Remove duplicate customers keeping only the first occurrence.
-- Hint: Use ROW_NUMBER() and delete rows > 1.

DROP TABLE if EXISTS first_occurrence;
CREATE TEMPORARY TABLE first_occurrence as (SELECT * , ROW_NUMBER() OVER(partition by customer_name )as running_total from customers);

SELECT * from first_occurrence;

DELETE customer_id from first_occurrence where running_total > 1;


-- QUESTION 16
--------------------------------------------------------
-- Find the employee who joined earliest in each department.
-- Hint: Order by joining_date ASC inside ROW_NUMBER().

SELECT * , ROW_NUMBER() OVER(partition by department ORDER BY joining_date) as joined_earliest from employees;


--------------------------------------------------------
-- QUESTION 17
--------------------------------------------------------
-- Calculate salary difference between an employee and the previous employee ordered by joining date.
-- Hint: Use LAG(salary).

SELECT * , LAG(salary) OVER(ORDER BY joining_date ASC)as salary_diff from employees;


--------------------------------------------------------
-- QUESTION 18
--------------------------------------------------------
-- Find percentage contribution of each employee salary to total salary expenditure.
-- Hint: Divide salary by SUM(salary) OVER().

SELECT * , SUM(salary) OVER()as salary_diff from employees;


--------------------------------------------------------
-- QUESTION 19
--------------------------------------------------------
-- Calculate running total of order amount for each customer.
-- Hint: Use PARTITION BY customer_name.


select * from orders;

SELECT * , SUM(amount) OVER(PARTITION BY customer_name order by amount)as running_total from orders;


--------------------------------------------------------
-- QUESTION 20
--------------------------------------------------------
-- Find customers who placed more than one order.

select * from orders;

select * from orders;




/*=========================================================
                INITIAL SETUP
=========================================================*/
CREATE DATABASE mysql_test;
use mysql_test;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    joining_date DATE
);

INSERT INTO employees VALUES
(1,'John','IT',80000,'2022-01-10'),
(2,'Mary','HR',60000,'2021-06-15'),
(3,'David','IT',90000,'2020-02-20'),
(4,'Emma','Finance',75000,'2023-01-01'),
(5,'Robert','IT',85000,'2019-11-05');

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    order_date DATE,
    amount DECIMAL(10,2)
);

INSERT INTO orders VALUES
(101,'Alice','2025-01-01',100),
(102,'Alice','2025-01-05',200),
(103,'Alice','2025-01-10',300),
(104,'Bob','2025-01-03',150),
(105,'Bob','2025-01-08',250);

CREATE TABLE customers(
    customer_id INT,
    customer_name VARCHAR(50)
);

INSERT INTO customers VALUES
(1,'John'),
(2,'Mary'),
(3,'John'),
(4,'David'),
(5,'Mary');




SELECT * FROM employees;

SELECT * FROM orders;

SELECT * FROM customers;

/*=========================================================
                    QUESTIONS
=========================================================*/

--------------------------------------------------------
-- QUESTION 1
--------------------------------------------------------
-- Add an email column to employees table.
 
ALTER table employees  ADD (email varchar(30));



--------------------------------------------------------
-- QUESTION 2
--------------------------------------------------------
-- Update email address of employee_id = 1.

update employees set email='john@gmail.com' where employee_id = 1;


--------------------------------------------------------
-- QUESTION 3
--------------------------------------------------------
-- Give 10% salary increment to all IT employees.

update employees set 

--------------------------------------------------------
-- QUESTION 4
--------------------------------------------------------
-- Find employees earning more than the average salary.
-- Hint: Compare salary with AVG(salary).

select * from employees where salary > (select avg(salary) as average from employees);


--------------------------------------------------------
-- QUESTION 5
--------------------------------------------------------
-- Find the highest-paid employee in each department.


with high as (SELECT * ,row_number() over(partition by department order by salary desc) as high_pay from employees) 

SELECT * from high limit 3;


SELECT * ,row_number() over(partition by department order by salary desc) as high_pay from employees;

--------------------------------------------------------
-- QUESTION 6
--------------------------------------------------------
-- Find the top 2 highest-paid employees in each department.




--------------------------------------------------------
-- QUESTION 7
--------------------------------------------------------
-- Rank employees by salary within each department.

SELECT * ,rank() over(partition by department order by salary desc) as rank_emp from employees;


--------------------------------------------------------
-- QUESTION 8
--------------------------------------------------------
-- Assign dense rank to employees based on salary.

SELECT * ,dense_rank() over(partition by department order by salary desc) as dense_rank_emp  from employees;


--------------------------------------------------------
-- QUESTION 9
--------------------------------------------------------
-- Calculate running total of salaries ordered by joining date.
-- Hint: Use SUM() OVER(ORDER BY joining_date).

SELECT * from employees ;

SELECT * , SUM(salary) OVER(ORDER BY joining_date) as running_total from employees;


--------------------------------------------------------
-- QUESTION 10
--------------------------------------------------------
-- Show previous order amount for each customer.

SELECT * FROM orders;

SELECT * , LAG(amount) OVER(ORDER BY amount)as running_total from orders;


--------------------------------------------------------
-- QUESTION 11
--------------------------------------------------------
-- Show next order amount for each customer.

SELECT * , LEAD(amount) OVER(ORDER BY amount) as running_total from orders;

--------------------------------------------------------
-- QUESTION 12
--------------------------------------------------------
-- Find customers whose total purchase amount exceeds 300.

SELECT * FROM orders where amount >= 300;


-- --------------------------------------------------------
-- QUESTION 13
-- --------------------------------------------------------
-- Find duplicate customer names.

SELECT * FROM customers;

SELECT count(customer_name) from customers;
SELECT * ,dense_rank() over(partition by department order by salary desc) as dense_rank_emp  from employees;


--------------------------------------------------------
-- QUESTION 14
--------------------------------------------------------
-- Find the second highest salary.

SELECT * ,row_number() over(partition by department order by salary desc) as second_highest from employees ;

--------------------------------------------------------
-- QUESTION 15
--------------------------------------------------------
-- Remove duplicate customers keeping only the first occurrence.
-- Hint: Use ROW_NUMBER() and delete rows > 1.

DROP TABLE if EXISTS first_occurrence;
CREATE TEMPORARY TABLE first_occurrence as (SELECT * , ROW_NUMBER() OVER(partition by customer_name )as running_total from customers);

SELECT * from first_occurrence;

DELETE customer_id from first_occurrence where running_total > 1;


-- QUESTION 16
--------------------------------------------------------
-- Find the employee who joined earliest in each department.
-- Hint: Order by joining_date ASC inside ROW_NUMBER().

SELECT * , ROW_NUMBER() OVER(partition by department ORDER BY joining_date) as joined_earliest from employees;


--------------------------------------------------------
-- QUESTION 17
--------------------------------------------------------
-- Calculate salary difference between an employee and the previous employee ordered by joining date.
-- Hint: Use LAG(salary).

SELECT * , LAG(salary) OVER(ORDER BY joining_date ASC)as salary_diff from employees;


--------------------------------------------------------
-- QUESTION 18
--------------------------------------------------------
-- Find percentage contribution of each employee salary to total salary expenditure.
-- Hint: Divide salary by SUM(salary) OVER().

SELECT * , SUM(salary) OVER()as salary_diff from employees;


--------------------------------------------------------
-- QUESTION 19
--------------------------------------------------------
-- Calculate running total of order amount for each customer.
-- Hint: Use PARTITION BY customer_name.


select * from orders;

SELECT * , SUM(amount) OVER(PARTITION BY customer_name order by amount)as running_total from orders;


--------------------------------------------------------
-- QUESTION 20
--------------------------------------------------------
-- Find customers who placed more than one order.

select * from orders;

select * from orders;






 

 