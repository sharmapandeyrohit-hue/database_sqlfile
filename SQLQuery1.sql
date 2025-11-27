CREATE DATABASE STUDENT;
CREATE TABLE student(  
  student_id int PRIMARY KEY,
  name varchar(100),
  grade varchar(100),
  address varchar(106)
);

CREATE TABLE teacher(  
  teacher_id int PRIMARY KEY,
  name varchar(100),
  subject varchar(100),
  phone varchar(100)
);

CREATE TABLE teaches(  
 teacher_id int,
 foreign key(teacher_id) references teacher(teacher_id),
 student_id int,
 foreign key(student_id) references student(student_id),
 
);
CREATE TABLE exam(
 exam_id int PRIMARY KEY,
 date date,
 subject varchar(100)
);
