
CREATE DATABASE SMS;

CREATE TABLE STUDENT(
s_id int primary key,
s_name varchar(255),
s_address varchar(255)
);


insert into STUDENT values(4,'jeevan pandey','butwal'),(5,'jeevan pandey','butwal');
drop table STUDENT;

UPDATE STUDENT
SET s_address='Dumkibas'
where s_id = 1;

DELETE FROM STUDENT
WHERE s_id = 1;

select * from STUDENT;
select * from COURSE;

drop table COURSE;
drop table STUDENT;

CREATE TABLE COURSE (
    c_id INT PRIMARY KEY,
    c_name VARCHAR(255),
    s_id INT,
    FOREIGN KEY (s_id) REFERENCES STUDENT(s_id)
);
INSERT INTO COURSE(c_id,c_name,s_id) VALUES(2,'oops',5),(3,'DBMS',5),(4,'oops',4),(5,'DBMS',4);

