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


