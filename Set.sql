-- Set number 1

 --Create the following tables:
----Students(S_ID, name, address, DOB, phone)
---Courses(C_ID, CName, credit, Teacher)



CREATE TABLE Students(
S_ID INT PRIMARY KEY,
name varchar(255),
address varchar(255),
DOB date,
phone varchar(255)
);
CREATE TABLE Courses(
C_ID INT PRIMARY KEY,
CName VARCHAR(255) NOT NUll,
Credit Decimal(2,1) CHECK(Credit > 0),
Teacher VARCHAR(255)
);

--b) Insert at least 2 records into both tables.

INSERT INTO Students (S_ID, name, address, DOB, phone) values
(3,'ARupesh','Dumkibas','2066-04-19','9841845783'),
(4, 'ASantosh Sharma', 'Pokhara', '2010-08-21', '9822222222');

INSERT INTO Courses (C_ID, CName, Credit, Teacher) VALUES
(105, 'Mathematics', 3.5, 'Dr. Sharma'),
(106, 'Science', 4.0, 'Prof. Koirala');

--c) Update the address of a student whose S_ID = 2

UPDATE Students
SET address = 'Kathmandu'
WHERE S_ID = 2

--d) Display all students whose name starts with 'A'.

select * from Students
where name like 'A%'

--e) Select all courses having credit greater than 3.

select * from Courses
where credit  >3

--f) Delete the course whose CName = 'Mathematics'.


Delete from Courses 
where CName ='Mathematics'


-- Set number 2
-- a)Create the following tables:
-- Employee( E_ID, EName, Address, Salary, DeptID)
-- Department(DeptID, DeptName, Location)
create table Employee(
E_ID INT PRIMARY KEY,
EName VARCHAR(100),
Address VARCHAR(100),
Salary Varchar(100),
DeptID INT FOREIGN KEY(DeptID) REFERENCES Department(DeptID)
);
create table Department(
DeptID INT PRIMARY KEY,
DeptName VARCHAR (100),
Location VARCHAR (100),
);


--b) Insert at least 2 employees and 2 departments.
INSERT INTO Department(DeptID, DeptName, Location) values(3,'IT','United State of America'),
(4,'Fakebook','United Kindom');

INSERT INTO Employee( E_ID, EName, Address, Salary, DeptID) values(103,'Saurab','Dumkibas','40000',3),
(104,'kopila','Katmandu','60000',4);

-- c) Update the salary of employee whose E_ID = 101 to 65000.
   Update Employee
   set Salary = 65000
   where E_ID = 101

--d) Display all employees working in 'IT' department.
  

--e) Select employees whose salary is more than 50000.
select * from Employee
where salary > 50000
--f) Delete employees belonging to the 'HR' department.



select * from Department;
select * from Employee;