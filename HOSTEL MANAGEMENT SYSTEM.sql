CREATE DATABASE hostel_db;
USE hostel_db;
show databases;


-- creating Hostel Table 
CREATE TABLE hostel (
    hostel_id INT PRIMARY KEY,
    hostel_name VARCHAR(50),
    location VARCHAR(100)
);
select * from hostel;

-- creating room table 
CREATE TABLE room (
    room_id INT PRIMARY KEY,
    hostel_id INT,
    capacity INT,
    available_beds INT,
    FOREIGN KEY (hostel_id) REFERENCES hostel(hostel_id)
);
select * from room;

-- creating table student 
CREATE TABLE student (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    gender VARCHAR(10),
    phone VARCHAR(15),
    course VARCHAR(50)
);
select * from student; 

-- creating allocation table 
CREATE TABLE allocation (
    allocation_id INT PRIMARY KEY,
    student_id INT,
    room_id INT,
    date_of_join DATE,
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (room_id) REFERENCES room(room_id)
);

select * from allocation;

-- creating fees table 
CREATE TABLE fees (
    fee_id INT PRIMARY KEY,
    student_id INT,
    amount INT,
    status VARCHAR(20),
    payment_date DATE,
    FOREIGN KEY (student_id) REFERENCES student(student_id)
);
select * from fees;
 
-- creating staff table 
CREATE TABLE staff (
    staff_id INT PRIMARY KEY,
    name VARCHAR(50),
    role VARCHAR(50),
    phone VARCHAR(15)
);
select * from staff;

-- creating complaint table 
CREATE TABLE complaint (
    complaint_id INT PRIMARY KEY,
    student_id INT,
    description TEXT,
    status VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES student(student_id)
);
select 8 from complaint;


-- inserting the data in the tables 
INSERT INTO hostel VALUES
(1, 'Boys Hostel', 'Block A'),
(2, 'Girls Hostel', 'Block B');

INSERT INTO room VALUES
(101, 1, 3, 2),
(102, 1, 2, 1),
(103, 1, 4, 3),
(201, 2, 3, 1),
(202, 2, 2, 2),
(301, 1, 2, 1);


INSERT INTO student VALUES
(1, 'Rahul Sharma', 'Male', '9876543210', 'CSE'),
(2, 'Amit Verma', 'Male', '9876543211', 'ECE'),
(3, 'Neha Singh', 'Female', '9876543212', 'IT'),
(4, 'Priya Gupta', 'Female', '9876543213', 'CSE'),
(5, 'John Doe', 'Male', '9876543214', 'MBA'),
(6, 'Anjali Mehta', 'Female', '9876543215', 'BBA');



INSERT INTO allocation VALUES
(1, 1, 101, '2026-01-10'),
(2, 2, 101, '2026-01-11'),
(3, 3, 201, '2026-01-12'),
(4, 4, 202, '2026-01-13'),
(5, 5, 301, '2026-01-14');


INSERT INTO fees VALUES
(1, 1, 50000, 'Paid', '2026-02-01'),
(2, 2, 50000, 'Unpaid', NULL),
(3, 3, 45000, 'Paid', '2026-02-02'),
(4, 4, 45000, 'Paid', '2026-02-03'),
(5, 5, 60000, 'Unpaid', NULL),
(6, 6, 40000, 'Paid', '2026-02-05');


INSERT INTO staff VALUES
(1, 'Mr. Sharma', 'Warden', '9999999991'),
(2, 'Mrs. Kapoor', 'Assistant Warden', '9999999992'),
(3, 'Ramesh Kumar', 'Security', '9999999993'),
(4, 'Sita Devi', 'Cleaner', '9999999994');


INSERT INTO complaint VALUES
(1, 1, 'Fan not working', 'Pending'),
(2, 2, 'Water leakage in bathroom', 'Resolved'),
(3, 3, 'WiFi not working', 'Pending'),
(4, 4, 'Light not working', 'Resolved'),
(5, 5, 'AC not cooling', 'Pending');



-- USING SELECT QUERY TO DISPLAY THE INSERTED DATA 
SELECT * FROM hostel;
SELECT * FROM room;
SELECT * FROM student;
SELECT * FROM allocation;
SELECT * FROM fees;
SELECT * FROM staff;
SELECT * FROM complaint;

-- selecting data using where clause 
SELECT * FROM student
WHERE gender = 'Male';


SELECT * FROM student
WHERE gender = 'Female';

SELECT * FROM student
WHERE course = 'CSE';

-- sorting conditions 
SELECT * FROM student
ORDER BY name;

SELECT * FROM student
ORDER BY course DESC;

SELECT * FROM room
WHERE capacity > 2;

SELECT * FROM room
WHERE available_beds > 0;

-- USING AGGREGATE FUNCTIONS 
SELECT COUNT(*) AS total_students FROM student;
 SELECT MAX(amount) FROM fees;
 SELECT AVG(amount) FROM fees;
 
-- UPDATING THE DATA 
UPDATE fees
SET status = 'Paid'
WHERE student_id = 2;

-- DELETING THE DATA 
DELETE FROM complaint
WHERE complaint_id = 5;

-- DEMONSTRATING JOINS 




 



