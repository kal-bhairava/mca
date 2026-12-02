-- Q1. Create table Student (Rno, Name, DOB, Gender, Class, College, City, Marks)
CREATE TABLE Student (
    Rno NUMBER(5) PRIMARY KEY,
    Name VARCHAR2(30),
    DOB DATE,
    Gender CHAR(1),
    Class VARCHAR2(10),
    College VARCHAR2(30),
    City VARCHAR2(20),
    Marks NUMBER(5,2)
);

-- Q2. Insert 5 records in student table
INSERT INTO Student VALUES (1, 'Aman Sharma', TO_DATE('12-03-2003', 'DD-MM-YYYY'), 'M', 'MCA', 'Punjabi University', 'Patiala', 78);
INSERT INTO Student VALUES (3, 'Simran Kaur', TO_DATE('25-07-2002', 'DD-MM-YYYY'), 'F', 'MCA', 'GNDU', 'Amritsar', 85);
INSERT INTO Student VALUES (5, 'Rohit Verma', TO_DATE('08-11-2003', 'DD-MM-YYYY'), 'M', 'BCA', 'Thapar Institute', 'Patiala', 64);
INSERT INTO Student VALUES (7, 'Neha Gupta', TO_DATE('19-01-2004', 'DD-MM-YYYY'), 'F', 'BCA', 'PU Chandigarh', 'Ludhiana', 27);
INSERT INTO Student VALUES (9, 'Karan Singh', TO_DATE('30-05-2002', 'DD-MM-YYYY'), 'M', 'MCA', 'LPU', 'Jalandhar', 55);

-- Q3. Display the information of all the students
SELECT * FROM Student;

-- Q4. Display the detail structure of student table
DESC Student;

-- Q5. Display Rno, Name and Class information of 'Patiala' students.
SELECT Rno, Name, Class FROM Student WHERE City = 'Patiala';

-- Q6. Display information on ascending order of marks
SELECT * FROM Student ORDER BY Marks ASC;

-- Q7. Change the marks of Rno 5 to 89.
UPDATE Student SET Marks = 89 WHERE Rno = 5;

-- Q8. Change the name and city of Rno 9.
UPDATE Student SET Name = 'Karanveer Singh', City = 'Mohali' WHERE Rno = 9;

-- Q9. Delete the information of 'Amritsar' city records
DELETE FROM Student WHERE City = 'Amritsar';

-- Q10. Delete the records of student where marks<30.
DELETE FROM Student WHERE Marks < 30;
