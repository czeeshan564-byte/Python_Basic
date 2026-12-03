-- Sun queries
-- Is a query within another query 
-- It is used when the result of one query is required as the input 
-- For another query

-- It consists of two queries:
-- 1. Inner query
-- Inner quer is also called as sub query 
-- Normally, inner query is executed first and then its result is used 
-- by outer query

-- 2.outer query 
-- Is the main query that will generate the results using the output of
-- the inner query

-- Display all the employees working under kavita's manager
-- 1.Find who is kavitas's manager 
select manager_id
from employees
where employee_name like 'kavita%';
-- find other employees working under same manager 
select employee_name 
from employees
where manager_id = 101;

-- Rather than executing both queries seprately , we can combine 
select employee_name 
from employees
where manager_id = (select manager_id
					from employees
					where employee_name like 'kavita%');
			
-- Display all the department located in the same location as that of 
-- Human resources 
select department_name 
from departments 
where location = (select location
				  from departments 
				  where department_name = 'Human resources');
                  
-- Inner query only one column should be mentioned in the select clause
-- Main query can have multiple columns

select *from projects;
select *from departments;
-- Display all the project handled by the department which is 
-- Handling NGO Donation system project
select project_name 
from projects 
where department_id =(select department_id 
from projects
where project_name = 'NGO Donation system');

-- Display emplyee earning more than the average salary of the company
select employee_name,salary
from employees 
where salary > (select avg(salary)
from employees);

-- Display the department wuth the lowest budget , use sub query
select department_name , budget 
from departments 
where budget =(select min(budget)
from departments);

-- Display the employee earning second highest salary 

select employee_name , salary 
from employees 
where salary <(select max(salary)
from employees)
order by salary desc
limit 1;

select employee_name , salary 
from employees 
where salary = (select max(salary)
from employees
where salary < (select max(salary)
from employees));

-- Multi row subquery 

-- Employees in Mumbai-based departments 
select employee_name , department_id, job_title
from employees
where department_id = (select department_id
						from departments 
						where location ='mumbai'); -- error

-- If the subquery return more than 1 row than, we cannot use 
-- Normal comparison operators , rather we will use 
-- operators like IN , ANY and All
select employee_name , department_id, job_title
from employees
where department_id in (select department_id
						from departments 
						where location ='mumbai');

select *from clients;
select *from projects;

-- Display all the Educationindustry related projects 
select project_name , client_id , status 
from projects
where client_id in (select client_id 
from clients 
where industry = 'education');

-- Display employees who are earning more than 
-- all the employees of department 20
select employee_name , salary
from employees
where salary >all (select salary 
from employees
where department_id = 20);

-- Display employees who are earning more than 
-- at least 1 employee of department 20
select employee_name , salary
from employees
where salary >any (select salary 
from employees
where department_id = 20);

-- Display projects with the bigger budget than 
-- every project handled by department 50 

select *from departments;

select project_name , budget 
from projects
where budget >all (select budget 
from projects 
where department_id =50);

-- Correlated subquery 
-- Is a subquery that refers toa column of the outer query
-- It is evaluated for each row pf the outer query

-- Display employee earning more than the average salary 
-- of thier department

select employee_name , salary , department_id
from employees e
where salary >= (select avg(salary) 
from employees 
where department_id = e.department_id);

-- Display the employees who are earning highest in thier department

select employee_name , salary , department_id
from employees e
where salary = (select max(salary) 
				from employees 
				where department_id = e.department_id);

-- Display the employees name with at least one project

select *from employee_projects;
select *from employees;

select distinct employee_name
from employees ep
join employee_projects e
on ep.employee_id = ep.employee_id;

-- Exists / Not Exists 
-- Check if the record exists or Not.
-- It will give result in true/false

select employee_name 
from employees e
where exists ( select 1
from employee_projects
where employee_id = e.employee_id);

-- Display employee with no projects 

select employee_name 
from employees e
where not exists ( select 1
					from employee_projects
					where employee_id = e.employee_id);


-- Display employees who manage at least one person 

select employee_name
from employees e
where exists (select 1
				from employees
                where manager_id = e.employee_id);

select *from employees;

-- Display employees who does not manage 

select employee_name
from employees e
where not exists (select 1
				from employees
                where manager_id = e.employee_id);

use company_projects;










