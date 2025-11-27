-- Create database
CREATE DATABASE drpt;
USE drpt;

-- Create Doctor table
CREATE TABLE Doctor (
    DName VARCHAR(100) PRIMARY KEY,
    Reg_no VARCHAR(100)
);
-- Create Patient table
CREATE TABLE Patient (
    PName VARCHAR(100) PRIMARY KEY,
    Discase VARCHAR(100)
);


-- Create AssignedTo table
CREATE TABLE AssignedTo (
    PName VARCHAR(100),
    FOREIGN KEY (PName) REFERENCES Patient(PName),
    DName VARCHAR(100),
    FOREIGN KEY (DName) REFERENCES Doctor(DName)
);



-- Query: Patients assigned to more than one doctor


-- Insert data into Doctor
INSERT INTO Doctor (DName, Reg_no) VALUES
('Dr. Sharma', 'REG123'),
('Dr. Koirala', 'REG456'),
('Dr. Thapa', 'REG789');

-- Insert data into Patient
INSERT INTO Patient (PName, Discase) VALUES
('Ramm', 'Fever'),
('Sitaa', 'Diabetes'),
('Ritaa', 'Polio'),
('Harii', 'Asthma');

-- Insert data into AssignedTo
INSERT INTO AssignedTo (PName, DName) VALUES
('Ram', 'Dr. Sharma'),
('Ritaa', 'Dr. Koirala'),
('Hari', 'Dr. Thapa'),
('Hari', 'Dr. Sharma');

-- View tables
SELECT * FROM Doctor;
SELECT * FROM Patient;
SELECT * FROM AssignedTo;
select a.DName from AssignedTo a 
JOIN Patient p ON a.PName=p.PName 
where discase='polio';
SELECT PName 
FROM AssignedTo
GROUP BY PName
HAVING COUNT(Distinct DName) > 1;





