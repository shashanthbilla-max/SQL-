use module7;

select * from Employees;

#single row subquries
 select * from Employees where Salary > ( select avg(Salary) from Employees);

 alter table Employees add Department_ID int;

 UPDATE Employees
SET Department_ID =
CASE
    WHEN Department = 'IT' THEN 1
    WHEN Department = 'HR' THEN 2
    WHEN Department = 'Finance' THEN 3
    WHEN Department = 'Sales' THEN 4
END;

select * from Employees;

#multiple subquries

select Emp_Name,Department_ID from Employees where Department_ID in
(select Department_ID from Employees where Emp_Name='Sai');

select Emp_Name,Salary from Employees where Salary>any
(select Salary from Employees where Department_ID=2);

select Emp_Name,Salary from Employees where Salary>all
(select Salary from Employees where Department_ID=2);

#corelated subquries

select e1.Emp_Name,e1.Department_ID,e1.Salary from Employees e1
where e1.Salary>(
select avg(e2.Salary) from Employees e2 where e1.Department_ID=e2.Department_ID); 

select * from Employees;

#exists
select Department from Employees e1 where exists
( select 1 from Employees e2 where e1.Department_ID=e2.Department_ID
);

derived table
select Department,avgsalary from(
select Department,avg(Salary) as Avgsalary from Employees group by Department) as DeptSalary where Avgsalary>50000;







































































