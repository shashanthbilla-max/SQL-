create database practice3;

use practice3;

create table employee(employeeid int primary key,employee_name varchar(30),department varchar(30),salary float);

insert into employee values(101,'kiran','HR','400000'),
(102,'varun','MARKETING','500000'),
(103,'shashi','IT','600000'),
(104,'vikky','HR','700000'),
(105,'sheshulu','FINANCIAL','800000');

select * from employee;

select employee_name as name,salary as montlysalary from employee;

select E.employee_name,E.salary from employee as E

#comparison operators
select * from employee where salary=600000;

select * from employee where salary!=600000;

select * from employee where salary > 600000;

select * from employee where salary<600000;

select * from employee where salary>=600000;

select * from employee where salary<=600000;

#logical operators

select * from employee where salary>600000 AND department='HR';

select * from employee where salary>600000 OR department='HR';

select * from employee where not department='HR';

select * from employee where department='IT' OR department='HR' AND salary>600000;

#using this quries

select * from employee where (department='IT' OR department='HR') AND salary>600000;

#special keys

select * from employee where salary between 200000 and 600000;

select * from employee where employeeid is null;

select * from employee where employeeid is not null;

select * from employee where employee_name like 'S%';

select * from employee where employee_name like 'Shashi%';

#refering quries results

create table employees(employeeid int primary key,employee_name varchar(30),department varchar(30),salary float);

insert into employees values(101,'kiran','HR',400000),
(102,'varun','MARKETING',500000),
(103,'shashi','IT',600000),
(104,'vikky','HR',700000),
(105,'sheshulu','FINANCIAL',800000);

select * from employees;

select distinct employee_name,department from employees;

select distinct department from employees;

select * from employees order by salary desc;

select * from employees order by salary asc;

select top 3 employee_name,salary from employees order by salary 

aggerate funtions

select count(*) from employees;

update employees set department=null where employeeid=104;

#this command by the department not count in null values

select count(department) as totaldepartment from employees;

select avg(salary) from employees;

select sum(salary) from employees;

select min(salary) from employees;

select max(salary) from employees;

select sum(salary) from employees where department='IT';

select avg(salary) from employees where department='HR';

update employees set department='HR' where employeeid=104;

select department,sum(salary) AS sumsalary from employees group by department; 

select department,sum(salary) AS sumsalary from employees group by department having sum(salary)>500000;

select department,sum(salary) from employees where salary > 400000 group by department having sum(salary)>50000 order by sum(salary) desc; 

create table table1(id int,name varchar(30));

insert into table1 values(101,'sai'),(102,'shashi'),(103,'varun'),(104,'kiran'),(105,'raju');

select * from table1;

create table table2(id int,name varchar(30));

insert into table2 values(105,'raju'),(106,'shashanth'),(103,'varun'),(102,'shashi'),(107,'linga');

select * from table2;

select * from table1 union select * from table2; 

select * from table1 union all select * from table2; 

select * from table1 intersect select * from table2; 

select * from table1 expect select * from table2; 







