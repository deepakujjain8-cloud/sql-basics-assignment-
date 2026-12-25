-- Q1. Create a New Database and  Table for Employees
-- Task: Create a new database named  company_db and Create a table named  employees columns:
-- Ans 
CREATE DATABASE company_db;
USE company_db;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(50),
    salary INT,
    hire_date DATE
);
select * from employees ;

-- Q2. Insert Data into Employees Table
	-- Task:  Insert the following sample records into employee Tables 
 -- Ans    
INSERT INTO employees (employee_id, first_name, last_name, department, salary, hire_date)
VALUES
(101, 'Amit', 'Sharma', 'HR', 50000, '2020-01-15'),
(102, 'Riya', 'Kapoor', 'Sales', 75000, '2019-03-22'),
(103, 'Raj', 'Mehta', 'IT', 90000, '2018-07-11'),
(104, 'Neha', 'verma', 'IT', 85000, '2021-09-01'),
(105, 'Arjun', 'Singh', 'Finance', 60000,'2022-02-10');

select * From employees;

-- Q3 Display All Employee Records Sorted by Salary (Lowest to Highest)
-- Ans 
SELECT * FROM employees ORDER BY salary ASC;

-- Q4> Show Employees Sorted by Department (A–Z) and Salary (High → Low)
-- Ans 
SELECT * FROM employees ORDER BY department ASC, salary DESC;

-- Q5  List All Employees in the IT Department, Ordered by Hire Date (Newest First)
-- Ans 
SELECT * FROM employees
	WHERE department = 'IT'
		ORDER BY hire_date DESC; 

-- Q6  Create and Populate a Sales Table
 -- Task Create a table  to track Sales Data
 -- Ans 
 CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    amount INT,
    sale_date DATE
);

INSERT INTO sales (sale_id, customer_name, amount, sale_date)
VALUES
(1, 'Aditi', 1500, '2024-08-01'),
(2, 'Rohan', 2200, '2024-08-03'),
(3, 'Aditi', 3500, '2024-09-05'),
(4, 'Meena', 2700, '2024-09-15'),
(5, 'Rohan', 4500, '2024-09-25');
select * from sales;

-- Q7 Display All Sales Records Sorted by Amount (Highest → Lowest)
-- Ans 
SELECT * FROM sales ORDER BY amount DESC;

-- Q8 Show All Sales Made by Customer “Aditi”;
-- Ans sales made by Aditi
SELECT * FROM sales WHERE customer_name = 'Aditi';

-- Q9 What is the Difference Between a Primary Key and a Foreign Key?
-- Ans 
--       A Primary Key is a column that uniquely identifies each record in a table.
--      It cannot have NULL values and cannot have duplicate values. 
--      There can be only one primary key in a table. Example: employee_id in employees table.

--      A Foreign Key is a column that links one table to another table.
--      It refers to the primary key of another table. It can have duplicate values and NULL values.
--      There can be multiple foreign keys in a table. It is used to maintain relationship between two tables.

-- Q10. Q10. What Are Constraints in SQL and Why Are They Used?
-- Ans 
	-- Constraints in SQL are rules applied on columns of a table to control what type of data can be inserted.
    -- They are used to maintain accuracy, validity and integrity of data in the database.
    -- Common constraints are:   (Constraints help to prevent wrong, duplicate and invalid data entry in the table.)
			-- 1. PRIMARY KEY - Uniquely identifies each record, no NULL and no duplicate.
            -- 2. NOT NULL - Column cannot have empty value
            -- 3. UNIQUE - All values in column must be different.
            -- 4. FOREIGN KEY - Links two tables together.
            -- 5. CHECK - Checks that value satisfies a condition, for example salary > 0.
            -- 6. DEFAULT - Gives a default value if no value is inserted.
            