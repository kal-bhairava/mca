/*
1. Create table dept (deptno, dept_name) where deptno is primary key, dept_name in (Acc,
comp, elect)
*/
CREATE TABLE Dept (
    DeptNo NUMBER(3) PRIMARY KEY,
    Dept_Name VARCHAR2(10) CONSTRAINT dept_name_chk CHECK (Dept_Name IN ('Acc', 'comp', 'elect'))
);

/*
2. Create table emp (empno, emp_name, job, sal, deptno, mgr_no) where empno is primary
key, emp_name is unique, job in (Prof, AP, and Lect), sal is NOT NULL, deptno is foreign
key, mgr_no is a self-referential foreign key.
*/
CREATE TABLE Emp (
    EmpNo NUMBER(4) PRIMARY KEY,
    Emp_Name VARCHAR2(20) CONSTRAINT emp_name_uk UNIQUE,
    Job VARCHAR2(10) CONSTRAINT emp_job_chk CHECK (Job IN ('Prof', 'AP', 'Lect')),
    Sal NUMBER(8,2) NOT NULL,
    DeptNo NUMBER(3) CONSTRAINT emp_dept_fk REFERENCES Dept(DeptNo),
    Mgr_No NUMBER(4) CONSTRAINT emp_mgr_fk REFERENCES Emp(EmpNo)
);

-- 3. Create table S (sno, sname, city) where sno is primary key
CREATE TABLE S (
    Sno VARCHAR2(5) PRIMARY KEY,
    Sname VARCHAR2(20),
    City VARCHAR2(20)
);

-- 4. Create table P (pno, pname, color) where pno is primary key
CREATE TABLE P (
    Pno VARCHAR2(5) PRIMARY KEY,
    Pname VARCHAR2(20),
    Color VARCHAR2(10)
);

-- 5. Create table J (jno, jname, city) where jno is primary key
CREATE TABLE J (
    Jno VARCHAR2(5) PRIMARY KEY,
    Jname VARCHAR2(20),
    City VARCHAR2(20)
);

/*
6. Create table SPJ (sno, pno, jno, qty) where (sno, pno, jno) is a composite primary key
and sno, pno, jno are foreign keys.
*/
CREATE TABLE SPJ (
    Sno VARCHAR2(5) REFERENCES S(Sno),
    Pno VARCHAR2(5) REFERENCES P(Pno),
    Jno VARCHAR2(5) REFERENCES J(Jno),
    Qty NUMBER(5),
    PRIMARY KEY (Sno, Pno, Jno)
);

-- 7. Insert at least 5 appropriate records in the above tables. (DEPT)
INSERT INTO Dept VALUES (101, 'Acc');
INSERT INTO Dept VALUES (102, 'elect');
INSERT INTO Dept VALUES (103, 'comp');
INSERT INTO Dept VALUES (104, 'Acc');
INSERT INTO Dept VALUES (105, 'comp');

-- 7. (EMP)
INSERT INTO Emp VALUES (100, 'Aman', 'Prof', 90000, 101, NULL);
INSERT INTO Emp VALUES (111, 'Suresh', 'Prof', 85000, 104, NULL);
INSERT INTO Emp VALUES (112, 'Ravi', 'AP', 70000, 101, 100);
INSERT INTO Emp VALUES (113, 'Neha', 'Lect', 45000, 103, 112);
INSERT INTO Emp VALUES (114, 'Karan', 'Lect', 40000, 104, 111);
INSERT INTO Emp VALUES (115, 'Pooja', 'Lect', 42000, 102, 112);
INSERT INTO Emp VALUES (116, 'Rahul', 'AP', 60000, 101, 112);
INSERT INTO Emp VALUES (117, 'Simran', 'Lect', 48000, 105, 100);

-- 7. (S)
INSERT INTO S VALUES ('S1', 'Ramesh', 'Patiala');
INSERT INTO S VALUES ('S2', 'Gurpreet', 'Ludhiana');
INSERT INTO S VALUES ('S3', 'Ankit', 'Amritsar');
INSERT INTO S VALUES ('S4', 'Harpreet', 'Mohali');
INSERT INTO S VALUES ('S5', 'Vikas', 'Patiala');

-- 7. (P)
INSERT INTO P VALUES ('P1', 'Nut', 'Red');
INSERT INTO P VALUES ('P2', 'Bolt', 'Green');
INSERT INTO P VALUES ('P3', 'Screw', 'Blue');
INSERT INTO P VALUES ('P4', 'Cam', 'Red');
INSERT INTO P VALUES ('P5', 'Cog', 'Black');

-- 7. (J)
INSERT INTO J VALUES ('J1', 'Sorter', 'Patiala');
INSERT INTO J VALUES ('J2', 'Display', 'Ludhiana');
INSERT INTO J VALUES ('J3', 'Scanner', 'Amritsar');
INSERT INTO J VALUES ('J4', 'Console', 'Mohali');
INSERT INTO J VALUES ('J5', 'Printer', 'Jalandhar');

-- 7. (SPJ)
INSERT INTO SPJ VALUES ('S1', 'P1', 'J1', 200);
INSERT INTO SPJ VALUES ('S1', 'P2', 'J2', 150);
INSERT INTO SPJ VALUES ('S2', 'P3', 'J1', 400);
INSERT INTO SPJ VALUES ('S3', 'P4', 'J3', 100);
INSERT INTO SPJ VALUES ('S4', 'P5', 'J4', 300);
INSERT INTO SPJ VALUES ('S5', 'P1', 'J5', 250);

-- 8. Drop the NOT NULL constraints from EMP table.
ALTER TABLE Emp MODIFY Sal NULL;

-- 9. Check all the constraints name and their type of EMP table.
SELECT Constraint_Name, Constraint_Type FROM User_Constraints WHERE Table_Name = 'EMP';

-- 10. Drop the unique constraint on EMP_NAME of EMP table.
ALTER TABLE Emp DROP CONSTRAINT emp_name_uk;

-- 11. Drop the Foreign Key constraint on DEPTNO
ALTER TABLE Emp DROP CONSTRAINT emp_dept_fk;

-- 12. Add Foreign Key constraint on DEPTNO as a table label constraint.
ALTER TABLE Emp ADD CONSTRAINT emp_dept_fk FOREIGN KEY (DeptNo) REFERENCES Dept(DeptNo);

-- 13. Drop the Check constraint from DEPT table.
ALTER TABLE Dept DROP CONSTRAINT dept_name_chk;

-- 14. Add COMM column in EMP table (default value 0).
ALTER TABLE Emp ADD Comm NUMBER(8,2) DEFAULT 0;

-- 15. Drop Default constraint from EMP.
ALTER TABLE Emp MODIFY Comm DEFAULT NULL;

-- 16. Create duplicate copy of EMP table.
CREATE TABLE Emp_Copy AS SELECT * FROM Emp;

-- 17. Copy the structure of DEPT table to a new table with different column names.
CREATE TABLE Dept_New (Dno, Dname) AS SELECT * FROM Dept;

/*
18. Copy the structure of DEPT table to a new table with different column names without
any records copied from DEPT.
*/
CREATE TABLE Dept_Empty (Dno, Dname) AS SELECT * FROM Dept WHERE 1 = 2;

-- 19. Change the name and job of the employee whose EMPNO = 100.
UPDATE Emp SET Emp_Name = 'Amandeep', Job = 'AP' WHERE EmpNo = 100;

-- 20. Delete the record of employee who belong to computer department.
DELETE FROM Emp WHERE DeptNo IN (SELECT DeptNo FROM Dept WHERE Dept_Name = 'comp');

-- 21. Delete deptno 101 from Dept table and set NULL to the corresponding deptno in EMP table.
UPDATE Emp SET DeptNo = NULL WHERE DeptNo = 101;
DELETE FROM Dept WHERE DeptNo = 101;

-- 22. Delete deptno 102 from Dept table and its corresponding record from EMP table.
DELETE FROM Emp WHERE DeptNo = 102;
DELETE FROM Dept WHERE DeptNo = 102;

-- 23. Delete the empno 111 who is the manager of the employee whose empno is 114.
UPDATE Emp SET Mgr_No = NULL WHERE Mgr_No = 111;
DELETE FROM Emp WHERE EmpNo = 111;

/*
24. Delete the record of 'Ravi' whose empno is 112 and set the mgr_no to NULL for all the
employees for whom Ravi is the manager.
*/
UPDATE Emp SET Mgr_No = NULL WHERE Mgr_No = 112;
DELETE FROM Emp WHERE EmpNo = 112 AND Emp_Name = 'Ravi';

-- 25. Drop the duplicate table of EMP.
DROP TABLE Emp_Copy;
