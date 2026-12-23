#different types of keys 

create database collage;

create table departments(department_id int primary key,department_name varchar(20));

insert into departments values(101,'cse'),
(102,'ece'),
(103,'eee'),
(104,'aiml'),
(105,'ds');

select * from departments;

create table students(student_id int primary key,student_name varchar(20),email varchar(20) unique,department_id int foreign key references departments(department_id));

insert into students values(1,'shashi','shashi@gmmail.com',101),
(2,'varun','varun@gmail.com',102),
(3,'sheshulu','sheshulu@gmail.com',103);

select * from students;

CREATE TABLE Student_Marks
(
    Student_ID INT,
    Student_Name VARCHAR(50),
    Subject VARCHAR(30),
    Marks INT,

    PRIMARY KEY (Student_ID, Subject)
);

INSERT INTO Student_Marks VALUES
(101, 'Ravi', 'SQL', 90),
(101, 'Ravi', 'Excel', 85),
(101, 'Ravi', 'Python', 95),
(102, 'Suresh', 'SQL', 80),
(102, 'Suresh', 'Excel', 75);

select * from Student_Marks;


select * from Student_Marks where Student_ID=101;

UPDATE Student_Marks
SET Marks = 98
WHERE Student_ID = 101
AND Subject = 'SQL';

#candiate key 

CREATE TABLE Student_Enrollment (
    Student_ID INT,
    Subject_ID VARCHAR(10),
    Name VARCHAR(50),
    Email VARCHAR(100),
    Course VARCHAR(30),
    PRIMARY KEY (Student_ID, Subject_ID)
);

CREATE TABLE Customers (
    Customer_ID INT NOT NULL,
    Customer_Name VARCHAR(50) NOT NULL,
    City VARCHAR(30)
);

INSERT INTO Customers (Customer_ID, Customer_Name, City)
VALUES (101, 'Ravi', 'Hyderabad');
INSERT INTO Customers (Customer_ID, Customer_Name, City)
values(102,'vikky','medak');

select * from Customers;

CREATE TABLE Orders (
    Order_ID INT,
    Customer_Name VARCHAR(50),
    Order_Status VARCHAR(20) DEFAULT 'Pending',
    Quantity INT DEFAULT 1
);

INSERT INTO Orders (Order_ID, Customer_Name)
VALUES (101, 'ravi');

select * from Orders;

CREATE TABLE Orders (
    Order_ID INT,
    Customer_Name VARCHAR(50),
    Order_Status VARCHAR(20) DEFAULT 'Pending',
    Quantity INT DEFAULT 1
);


CREATE TABLE Employee (
    Emp_ID INT,
    Emp_Name VARCHAR(50),
    Age INT CHECK (Age >= 18),
    Salary INT
);

INSERT INTO Employee
VALUES (101, 'Ravi', 25, 30000);

INSERT INTO Employee
VALUES (101, 'Ravi', 17, 30000);

select * from Employee;




CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(50)
);

CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID)
    REFERENCES Department(Dept_ID)
    ON DELETE CASCADE
);

INSERT INTO Department
VALUES
(1, 'HR'),
(2, 'IT');

select * from Department;

INSERT INTO Employees
VALUES
(101, 'Ravi', 1),
(102, 'Suresh', 1),
(103, 'Priya', 2);

select * from Employees;

delete from Department where Dept_ID=1;

drop table Employees;

CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Dept_ID INT NULL,
    FOREIGN KEY (Dept_ID)
    REFERENCES Department(Dept_ID)
    ON DELETE SET NULL
);

select * from Employees;

DELETE FROM Department
WHERE Dept_ID = 1;

CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50),
    Dept_ID INT,
    FOREIGN KEY (Dept_ID)
    REFERENCES Department(Dept_ID)
    ON DELETE NO ACTION
);

