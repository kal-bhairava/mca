-- Create tables DEPT (DEPTNO, DEPTNAME) and EMP (EMPNO, EMPNAME, DEPTNO, JOB, SALARY)
CREATE TABLE Dept (
    DeptNo NUMBER(3) PRIMARY KEY,
    DeptName VARCHAR2(15)
);

CREATE TABLE Emp (
    EmpNo NUMBER(4) PRIMARY KEY,
    EmpName VARCHAR2(20),
    DeptNo NUMBER(3) REFERENCES Dept(DeptNo),
    Job VARCHAR2(10),
    Salary NUMBER(8,2)
);

-- 1. Insert 10 appropriate records in each table. (DEPT)
INSERT INTO Dept VALUES (10, 'Acc');
INSERT INTO Dept VALUES (20, 'Sales');
INSERT INTO Dept VALUES (30, 'comp');
INSERT INTO Dept VALUES (40, 'elect');
INSERT INTO Dept VALUES (50, 'HR');
INSERT INTO Dept VALUES (60, 'Admin');
INSERT INTO Dept VALUES (70, 'Research');
INSERT INTO Dept VALUES (80, 'Marketing');
INSERT INTO Dept VALUES (90, 'Legal');
INSERT INTO Dept VALUES (100, 'Support');

-- 1. (EMP)
INSERT INTO Emp VALUES (1, 'Raj', 20, 'MANAGER', 5000);
INSERT INTO Emp VALUES (2, 'Simran', 20, 'SALESMAN', 2500);
INSERT INTO Emp VALUES (3, 'Aman', 20, 'SALESMAN', 2200);
INSERT INTO Emp VALUES (4, 'Neha', 20, 'CLERK', 1500);
INSERT INTO Emp VALUES (5, 'Rohit', 20, 'CLERK', 1800);
INSERT INTO Emp VALUES (6, 'Karan', 20, 'ANALYST', 3200);
INSERT INTO Emp VALUES (7, 'Pooja', 30, 'MANAGER', 4500);
INSERT INTO Emp VALUES (8, 'Vikas', 30, 'ANALYST', 3000);
INSERT INTO Emp VALUES (9, 'Riya', 10, 'CLERK', 1600);
INSERT INTO Emp VALUES (10, 'Arjun', NULL, 'CLERK', 1400);

-- 2. List the total number of employees?
SELECT COUNT(*) FROM Emp;

-- 3. List the total no of departments?
SELECT COUNT(*) FROM Dept;

-- 4. Display the employee details of each department for which they are working.
SELECT d.DeptNo, d.DeptName, e.EmpNo, e.EmpName, e.Job, e.Salary FROM Emp e, Dept d WHERE e.DeptNo = d.DeptNo ORDER BY d.DeptNo;

-- 5. List the total, maximum, & minimum salary for deptno 30?
SELECT SUM(Salary), MAX(Salary), MIN(Salary) FROM Emp WHERE DeptNo = 30;

-- 6. Display the name of the employee getting maximum salary?
SELECT EmpName FROM Emp WHERE Salary = (SELECT MAX(Salary) FROM Emp);

-- 7. Display the total salary for each department?
SELECT DeptNo, SUM(Salary) FROM Emp GROUP BY DeptNo;

-- 8. Display the total salary for each job.
SELECT Job, SUM(Salary) FROM Emp GROUP BY Job;

-- 9. Display the total salary for each job within each department.
SELECT DeptNo, Job, SUM(Salary) FROM Emp GROUP BY DeptNo, Job ORDER BY DeptNo;

-- 10. Display the average salary for each job in deptno 20.
SELECT Job, AVG(Salary) FROM Emp WHERE DeptNo = 20 GROUP BY Job;

-- 11. Display the total salary for each job excluding the 'manager' and 'salesman' job.
SELECT Job, SUM(Salary) FROM Emp WHERE Job NOT IN ('MANAGER', 'SALESMAN') GROUP BY Job;

/*
12. Display the average salary for each job in deptno 20, but only display those jobs
where average salary is greater than 2000 & display the output in descending order of
salary?
*/
SELECT Job, AVG(Salary) FROM Emp WHERE DeptNo = 20 GROUP BY Job HAVING AVG(Salary) > 2000 ORDER BY AVG(Salary) DESC;

/*
13. Display the total no of employees for each department excluding the deptno 10 &
display only those departments where more than five employees work. Display the output in
descending order of total no of employees?
*/
SELECT DeptNo, COUNT(*) FROM Emp WHERE DeptNo <> 10 GROUP BY DeptNo HAVING COUNT(*) > 5 ORDER BY COUNT(*) DESC;

/*
14. Display the total no of employees for each department excluding the 'comp' dept &
display only those departments where more than five employees work. Display the output in
descending order of total no of employees?
*/
SELECT d.DeptName, COUNT(*) FROM Emp e, Dept d WHERE e.DeptNo = d.DeptNo AND d.DeptName <> 'comp' GROUP BY d.DeptName HAVING COUNT(*) > 5 ORDER BY COUNT(*) DESC;

-- 15. Display total number of emp working in each job in each dept.
SELECT DeptNo, Job, COUNT(*) FROM Emp GROUP BY DeptNo, Job ORDER BY DeptNo, Job;

/*
16. List all the department name and their employees name even if for a department there
is no employees (A newly created department).
*/
SELECT d.DeptName, e.EmpName FROM Dept d LEFT OUTER JOIN Emp e ON d.DeptNo = e.DeptNo;

/*
17. List all the employees name and their department name even if for an employee there is
no department assigned (A newly joined employee).
*/
SELECT e.EmpName, d.DeptName FROM Emp e LEFT OUTER JOIN Dept d ON e.DeptNo = d.DeptNo;

/*
18. List all the departments name and their employees name irrespective whether for a
department any employees are there are not, and irrespective whether for an employee there
is any department assigned or not.
*/
SELECT d.DeptName, e.EmpName FROM Dept d FULL OUTER JOIN Emp e ON d.DeptNo = e.DeptNo;
