create database module7;

use module7;

CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Department VARCHAR(30),
    Salary INT,
    City VARCHAR(30));

    INSERT INTO Employees VALUES
(101, 'Shiva', 'IT', 50000, 'Hyderabad'),
(102, 'Shashanth', 'HR', 30000, 'Hyderabad'),
(103, 'Tharun', 'IT', 60000, 'Bangalore'),
(104, 'Raju', 'Finance', 40000, 'Chennai'),
(105, 'Ugendhar', 'HR', 35000, 'Hyderabad');

SELECT * FROM Employees;

################# DDL VIEW #######################
#CREATE VIEW
create view employeeview as select Emp_Name,Salary from Employees;

select * from employeeview;

select * from employeeview where Salary>=40000;

#ALTER VIEW

alter view employeeview as select Emp_Name,Salary,Department from Employees;


select * from employeeview;

#delete view

drop view employeeview;

################################  DML  ###########################################

#updated view
update employeeview set Salary='60000' where Emp_Name='Shiva';
 
 select * from employeeview;

#non updated views
select * from Employees;

CREATE VIEW EmployeesView AS
SELECT Emp_Name, AVG(Salary) AS Average_Salary
FROM Employees
GROUP BY Emp_Name;

select * from EmployeesView;

select * from Employees;

#######################################  index  ###################################################

#clustered index

create clustered index employeeindex on Employees(Emp_ID);

EXEC sp_helpindex 'Employees';

#non clustered index

create nonclustered index nonindex on Employees(Emp_Name);

select * from Employees where Emp_Name='raju';

#composite key

create index indexname on Employees(Department,Salary);

select * from Employees where Department='IT' and Salary>20000;

#unique

create unique index index_name on table(Emp_id);

insert into Employee values(Emp_ID,Emp_name,Salary,City);

###########################################CTE##############################################3
with highSalary
as
(
 select * from Employees
 where Salary>50000
 )
 select * from highSalary;

 #RECURSIVE CTE













































