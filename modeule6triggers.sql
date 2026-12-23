create database companyDB;

create table Employees(Emp_id int primary key,Emp_Name varchar(50),
Department varchar(30),Salary int,Experience int);

INSERT INTO Employees
(Emp_ID, Emp_Name, Department, Salary, Experience)
VALUES
(101, 'Shiva', 'IT', 25000, 1),
(102, 'Shashanth', 'IT', 40000, 2),
(103, 'Tharun', 'HR', 30000, 3),
(104, 'Raju', 'Finance', 45000, 4),
(105, 'Kiran', 'IT', 55000, 5),
(106, 'Arjun', 'HR', 35000, 2),
(107, 'Sai', 'Finance', 60000, 6),
(108, 'Rahul', 'IT', 70000, 7),
(109, 'Varun', 'Sales', 28000, 1),
(110, 'Naveen', 'Sales', 50000, 4);

select * from Employees;

create function annualsalary(@Salary int)
returns int
as
begin
return @Salary*12
end;

select dbo.annualsalary(30000) as annual_salary;

SELECT
    Emp_Name,
    Salary,
    dbo.annualsalary(Salary) AS Annual_Salary
FROM Employees;

CREATE FUNCTION GetITEmployees()
RETURNS TABLE
AS
RETURN
(
    SELECT *
    FROM Employees
    WHERE Department = 'IT'
);

select * from dbo.GetITEmployees();


create function highsalary()
returns @result table
(
Emp_ID int,
Emp_Name varchar(20),
Salary int
)
as
begin
insert into @result
select Emp_ID,Emp_Name,Salary
from Employees where Salary>40000;
return;
end;

select * from dbo.highsalary();


#procedures
CREATE PROCEDURE GetEmployees
AS
BEGIN
    SELECT * FROM Employees;
END;

exec GetEmployees;

CREATE PROCEDURE AddEmployee
    @ID INT,
    @Name VARCHAR(50),
    @Dept VARCHAR(30),
    @Salary INT,
    @Experience INT
AS
BEGIN
    INSERT INTO Employees
    VALUES (@ID, @Name, @Dept, @Salary, @Experience);
END;

EXEC AddEmployee
    @ID = 111,
    @Name = 'Praveen',
    @Dept = 'IT',
    @Salary = 35000,
    @Experience = 2;

SELECT * FROM Employees;

CREATE PROCEDURE UpdateSalary
    @ID INT,
    @NewSalary INT
AS
BEGIN
    UPDATE Employees
    SET Salary = @NewSalary
    WHERE Emp_ID = @ID;
END;

EXEC UpdateSalary
    @ID = 102,
    @NewSalary = 50000;

####################################TRIGGER#######################################################################
############DML###########################
CREATE DATABASE TriggerDB;

USE TriggerDB;

CREATE TABLE Employees
(
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Department VARCHAR(30),
    Salary INT
);

INSERT INTO Employees
VALUES
(101, 'Shiva', 'IT', 25000),
(102, 'Shashanth', 'IT', 40000),
(103, 'Tharun', 'HR', 30000),
(104, 'Raju', 'Finance', 45000),
(105, 'Kiran', 'IT', 55000);

#after insert

CREATE TRIGGER TRIGGERNAME ON Employees
after insert
as
begin
print 'new employee added successfully';
end;

insert into Employees values(106,'arjun','hr',350000);

#after update

CREATE TRIGGER TRIGGERbeforeupdate ON Employees
after update
as
begin
print 'updates employee details successfully';
end;

update Employees set Salary=40000 where Emp_id=102;

#after delete

CREATE TRIGGER TRIGGErafterdelete ON Employees
after delete
as
begin
print 'deleted employee successfully';
end;

delete from Employees where Emp_ID=105;

#before insert

CREATE TRIGGER CheckSalary
ON Employees
INSTEAD OF INSERT
AS
BEGIN
    IF EXISTS (
        SELECT 1
        FROM INSERTED
        WHERE Salary < 10000
    )
    BEGIN
        PRINT 'Salary is too low';
        RETURN;
    END;

INSERT INTO Employees
VALUES (111, 'Ravi', 'IT', 5000);

INSERT INTO Employees
VALUES (112, 'Praveen', 'IT', 25000);

SELECT * FROM Employees;


#before update

CREATE TRIGGER CheckSalaryUpdate
ON Employees
INSTEAD OF UPDATE
AS
BEGIN
    IF EXISTS
    (
        SELECT 1
        FROM INSERTED
        WHERE Salary > 100000
    )
    BEGIN
        PRINT 'Salary Limit Exceeded';
        RETURN;
    END;

    UPDATE E
    SET
        E.Emp_Name = I.Emp_Name,
        E.Department = I.Department,
        E.Salary = I.Salary
    FROM Employees E
    INNER JOIN INSERTED I
        ON E.Emp_ID = I.Emp_ID;
END;

UPDATE Employees
SET Salary = 150000
WHERE Emp_ID = 102;

UPDATE Employees
SET Salary = 80000
WHERE Emp_ID = 102;

SELECT * FROM Employees;

#before delete

CREATE TRIGGER CheckEmployeeDelete
ON Employees
INSTEAD OF DELETE
AS
BEGIN
    IF EXISTS
    (
        SELECT 1
        FROM DELETED
        WHERE Emp_ID = 101
    )
    BEGIN
        PRINT 'This Employee Cannot Be Deleted';
        RETURN;
    END;

    DELETE E
    FROM Employees E
    INNER JOIN DELETED D
        ON E.Emp_ID = D.Emp_ID;
END;


DELETE FROM Employees
WHERE Emp_ID = 101;

DELETE FROM Employees
WHERE Emp_ID = 102;


#############DDL######################
######AFTER CREATE####
CREATE TRIGGER MyDDLTrigger
ON DATABASE
AFTER CREATE_TABLE
AS
BEGIN
    PRINT 'Table created successfully';
END;

CREATE TABLE Test
(
    ID INT,
    Name VARCHAR(50)
);

#AFTER ALTER
CREATE TRIGGER AlterTableTrigger
ON DATABASE
AFTER ALTER_TABLE
AS
BEGIN
    PRINT 'Table structure changed successfully';
END;

ALTER TABLE Employees
ADD City VARCHAR(30);

#AFTER DROP

CREATE TRIGGER DropTableTrigger
ON DATABASE
AFTER DROP_TABLE
AS
BEGIN
    PRINT 'A table was deleted';
END;


CREATE TABLE TestTable
(
    ID INT,
    Name VARCHAR(50)
);

DROP TABLE TestTable;

########################BEFORE DDL COMMNADS TO USED IN ROLLBCK##############
CREATE TRIGGER PreventDropTable
ON DATABASE
FOR DROP_TABLE
AS
BEGIN
    PRINT 'Table deletion is not allowed';

    ROLLBACK;
END;

DROP TABLE TestTable;

#BEFORE CREATE

CREATE TRIGGER PreventCreateTable
ON DATABASE
FOR CREATE_TABLE
AS
BEGIN
    PRINT 'Table creation is not allowed';
    ROLLBACK;
END;

CREATE TABLE Demo
(
    ID INT
);

CREATE TRIGGER PreventAlterTable
ON DATABASE
FOR ALTER_TABLE
AS
BEGIN
    PRINT 'Table alteration is not allowed';
    ROLLBACK;
END;

ALTER TABLE Employees
ADD Age INT;







