CREATE DATABASE IF NOT EXISTS join_practice;
USE join_practice;
CREATE TABLE departments (
department_id INT PRIMARY KEY,
department_name VARCHAR(50),
location VARCHAR(50)
);
CREATE TABLE employees (
employee_id INT PRIMARY KEY,
employee_name VARCHAR(50),
department_id INT,
salary DECIMAL(10,2),
manager_id INT,
FOREIGN KEY (department_id)
REFERENCES departments(department_id),
FOREIGN KEY (manager_id)
REFERENCES employees(employee_id)
);
INSERT INTO departments (department_id, department_name, location) VALUES
(10, 'IT', 'Noida'),
(20, 'HR', 'Delhi'),
(30, 'Sales', 'Noida'),
(40, 'Finance', 'Delhi'),
(50, 'Marketing', 'Gurugram');

INSERT INTO employees (employee_id, employee_name, department_id, salary, manager_id) VALUES
(101, 'Amit', 10, 65000, NULL),
(102, 'Neha', 10, 50000, 101),
(103, 'Ravi', 20, 45000, NULL),
(104, 'Priya', 20, 55000, 103),
(105, 'Karan', 30, 40000, NULL),
(106, 'Simran', NULL, 35000, 101),
(107, 'Anjali', 10, 65000, 101),
(108, 'Vikram', NULL, 42000, NULL);

select * from departments;
select * from employees;

-- HR want employees who belong to a department. Display their names and department names.

select 
	e.employee_name,
    d.department_name
from employees e
inner join departments d
on e.department_id = d.department_id;

-- HR wnats every employee, including those without a department.

select 
	e.employee_name,
    d.department_name
from employees e
left join departments d
on e.department_id = d.department_id;

-- Management wants every department, including empty departments, with employee names.

select 
	e.employee_name,
    d.department_name
from employees e
right join departments d
on e.department_id = d.department_id;

-- Find departments that have no employees.

select 
    d.department_name
from departments d
left join employees e
on d.department_id = e.department_id
where e.employee_id is null;

-- Find employees who have not been assigned any department.

select e.employee_name
from employees e
left join departments d
on e.department_id = e.department_id
where d.department_id is null;

-- Find employees working in noida-based departments.

select 
	e.employee_name,
    d.department_name,
    d.location
from employees e
inner join departments d
on e.department_id = d.department_id
where d.location = 'Noida';

-- Find iT employees earning more than 55000.

select 
	e.employee_name,
    d.department_name,
    e.salary
from employees e
inner join departments d
on e.department_id = d.department_id
where d.department_name = 'IT'
and e.salary > 55000;

-- show employee name, department names and salaries, highest salary first.
select
	e.employee_name,
    d.department_name,
    e.salary
from employees e
inner join departments d
on e.department_id = d.department_id
order by e.salary desc;

-- Display every possible employee-department pairing for a planning exercise.

select
	e.employee_name,
    d.department_name
from employees e
cross join departments d;

-- show all employees and departments, including unmatched records on both sides.

select 
	e.employee_name,
    d.department_name
from employees e
left join departments d
on e.department_id = d.department_id

union

select 
	e.employee_name,
    d.department_name
from employees e
right join departments d 
on e.department_id = d.department_id;

-- count employees in each department, including empty departments.

select 
	d.department_name,
    count(e.employee_id) as total_employee
from departments d
left join employees e
on e.department_id = e.department_id
Group by d.department_id, d.department_name;

-- calculate each department's total salary expense, showing zero for empty departments.

select 
	d.department_name,
    sum(e.salary) as total_salary
from departments d
left join employees e
on d.department_id = d.department_id
group by d.department_id, d.department_id;

select
	d.department_name,
    case
		when sum(e.salary) is null then 0
        else sum(e.salary)
	end as total_salary
from departments d
left join employees e 
on d.department_id = e.department_id 
group by d.department_id, d.department_name;

-- find departments with at least two employees. 

select
	d.department_name,
    count(e.employee_id) as total_employees
from departments d
inner join employees e 
on d.department_id = e.department_id
group by d.department_id, d.department_id
having total_employees >= 2;

-- Find the average salary for each department with employees

select 
	d.department_name,
    avg(e.salary) as average_salary
from departments d
inner join employees e
on d.department_id = e.department_id
group by d.department_id, d.department_name;

-- Find highest paid emplyees(s) in each department, including ties.

select 
	e.employee_name,
    d.department_name,
    e.salary
from employees e
inner join departments d
on e.department_id = d.department_id
where e.salary = (
		select max(e2.salary)
        from employees e2
        where e2.department_id = e.department_id
);

-- Find employees earning more than their department average. 

select
	e.employee_name,
    d.department_name,
    e.salary
from employees e
inner join departments d
on e.department_id = d.department_id
where salary > (
	select AVG(e2.salary)
    from employees e2
    where e2.department_id = e.department_id
);

-- Display every employee with their manager name, including employees without a manager. 

select 
	e.employee_name,
    e.employee_name as manager_name
from employees e
left join employees m
on e.manager_id = m.employee_id;
