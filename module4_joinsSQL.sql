create database company;

CREATE TABLE employees_information(EmpID INT,EmpName VARCHAR(50),DeptID VARCHAR(10));

INSERT INTO employees_information VALUES
(101, 'John', 'D01'),
(102, 'Alice', 'D02'),
(103, 'Bob', 'D01'),
(104, 'David', 'D03'),
(105, 'Eve', 'D04');

INSERT INTO employees_information VALUES(106,'shashi',null);

CREATE TABLE Departments_information (DeptID VARCHAR(10),DeptName VARCHAR(50));

INSERT INTO Departments_information VALUES
('D01', 'IT'),
('D02', 'HR'),
('D03', 'Finance'),
('D04', 'Marketing'),
('D05', 'Sales');

#inner join

select e.EmpID,e.EmpName,e.DeptID,d.DeptName from employees_information as e inner join Departments_information as d on e.DeptID=d.DeptID order by e.EmpID;

#left join
select e.EmpID,e.EmpName,e.DeptID,d.DeptName from employees_information as e left join Departments_information as d on e.DeptID=d.DeptID order by e.EmpID;

#right join

select e.EmpID,e.EmpName,e.DeptID,d.DeptName from employees_information as e right join Departments_information as d on e.DeptID=d.DeptID order by e.EmpID,d.DeptID;

#full outer join

select e.EmpID,e.EmpName,e.DeptID,d.DeptName from employees_information as e full outer join Departments_information as d on e.DeptID=d.DeptID; 

#self join
CREATE TABLE Employeesss (
    EmpID INT,
    EmpName VARCHAR(50),
    ManagerID INT
);

INSERT INTO Employeesss(EmpID, EmpName, ManagerID)
VALUES
(101, 'Ravi', NULL),
(102, 'Kiran', 101),
(103, 'Arjun', 101),
(104, 'Priya', 102),
(105, 'Sneha', 102);

SELECT
    E.EmpName AS Employee,
    M.EmpName AS Manager
FROM Employeesss E
LEFT JOIN Employeesss M
ON E.ManagerID = M.EmpID;

#cross join
CREATE TABLE Studentss (
    StudentID INT,
    StudentName VARCHAR(50)
);

INSERT INTO Studentss VALUES
(1, 'Ravi'),
(2, 'Kiran'),
(3, 'Arjun');

CREATE TABLE Courses (
    CourseID INT,
    CourseName VARCHAR(50)
);

INSERT INTO Courses VALUES
(101, 'SQL'),
(102, 'Python'),
(103, 'Excel');

SELECT
    S.StudentID,
    S.StudentName,
    C.CourseID,
    C.CourseName
FROM Studentss S
CROSS JOIN Courses C;




