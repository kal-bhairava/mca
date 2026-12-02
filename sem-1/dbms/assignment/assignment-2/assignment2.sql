-- Create Emp table
CREATE TABLE Emp (
    EmpNo NUMBER(4) PRIMARY KEY,
    Ename VARCHAR2(20),
    Job VARCHAR2(15),
    Salary NUMBER(8,2),
    Commission NUMBER(8,2),
    DeptNo NUMBER(2)
);

-- Insert 5 records (NULL in commission for some)
INSERT INTO Emp VALUES (101, 'Raj', 'CLERK', 2500, NULL, 10);
INSERT INTO Emp VALUES (102, 'Abhay', 'SALESPERSON', 3000, 500, 20);
INSERT INTO Emp VALUES (103, 'Aakash', 'MANAGER', 5000, NULL, 10);
INSERT INTO Emp VALUES (104, 'Riya', 'CLERK', 1800, NULL, 20);
INSERT INTO Emp VALUES (105, 'Sanjana', 'SALESPERSON', 2200, 300, 40);

-- Q1) Get employee no and employee name who works in dept no 10 ?
SELECT EmpNo, Ename FROM Emp WHERE DeptNo = 10;

-- Q2) Display the employee names of those clerks whose salary > 2000 ?
SELECT Ename FROM Emp WHERE Job = 'CLERK' AND Salary > 2000;

-- Q3) Display name and job of Salesperson & Clerks ?
SELECT Ename, Job FROM Emp WHERE Job IN ('SALESPERSON', 'CLERK');

-- Q4) Display all details of employees whose salary between 2000 and 3000 ?
SELECT * FROM Emp WHERE Salary BETWEEN 2000 AND 3000;

-- Q5) Display all details of employees whose dept no is 10, 20, or 30 ?
SELECT * FROM Emp WHERE DeptNo IN (10, 20, 30);

-- Q6) Display name of those employees whose commission is NULL ?
SELECT Ename FROM Emp WHERE Commission IS NULL;

/*
Q7) Display dept no & salary in ascending order of dept no and with in each dept no salary
should be in descending order ?
*/
SELECT DeptNo, Salary FROM Emp ORDER BY DeptNo ASC, Salary DESC;

-- Q8) Display name of employees having two 'a' or 'A' chars in the name ?
SELECT Ename FROM Emp WHERE LOWER(Ename) LIKE '%a%a%';

-- Q9) Display the name of the employees whose second char is 'b' or 'B' ?
SELECT Ename FROM Emp WHERE LOWER(Ename) LIKE '_b%';

-- Q10) Display the name of the employees whose first or last char is 'a' or 'A' ?
SELECT Ename FROM Emp WHERE LOWER(Ename) LIKE 'a%' OR LOWER(Ename) LIKE '%a';

-- Q11) Display maximum, minimum, average salary of deptno 10 employees.
SELECT MAX(Salary), MIN(Salary), AVG(Salary) FROM Emp WHERE DeptNo = 10;

-- Q12) Display total number of employees working in deptno 20
SELECT COUNT(*) FROM Emp WHERE DeptNo = 20;

-- Q13) Display total salary paid to clerks
SELECT SUM(Salary) FROM Emp WHERE Job = 'CLERK';

-- Q14) Display system date
SELECT SYSDATE FROM DUAL;

-- Q15) Display the result of (12*12)/13
SELECT (12*12)/13 FROM DUAL;

-- Q16) Display info of 'raj' irrespective to the case in which the data is stored.
SELECT * FROM Emp WHERE LOWER(Ename) = 'raj';
