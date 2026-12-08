use coursedb;

CREATE TABLE if not exists employees(
	employee_id INT,
	first_name VARCHAR(50),
	last_name VARCHAR(50),
	hourly_pay DECIMAL(5, 2),
	hire_date DATE
);

select * from employees;

alter TABLE employees 
ADD phone_number VARCHAR(15);

alter TABLE employees 
RENAME COLUMN phone_number TO email;

alter TABLE employees 
MODIFY COLUMN email VARCHAR(100);
