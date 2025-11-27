create database question2081;
--answer of a
create table Students(
S_ID int primary key,
name varchar(100),
address varchar(100),
DOB date,
phone varchar(100));

create table Teachers(
T_ID int primary key,
name varchar(100),
address varchar(100),
salary Decimal(10,2),
subject varchar(100)
);

--question no B
insert into Students(S_ID,name,address,DOB,phone)
values(3,'aapil tripati','dumkibas','2066-05-14','9867932399'),
	   (4,'Saurab subedi','dumkibas','2066-08-26','989373429');

insert into Teachers(T_ID,name,address,salary,subject)
values(1,'Rohit Sharma','khaireni','54000','dbms'),
	  (2,'Kewal Thanait','Chormara','60000','oops');
--C NO ANSWER
update Students 
set address = 'Tokha'
where S_ID =101;

--D NO ANS
Select * from Students where name like 'S%';

--e no answer
Select * from Teachers where salary > 15000;

--f no asnwer
Delete from Teachers 
where subject='dbms';



