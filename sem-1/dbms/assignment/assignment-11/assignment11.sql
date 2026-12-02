-- Create table Student (Rollno, name, age, mark1, mark2, mark3, total) for Q1 - Q6
CREATE TABLE Student (
    rollno NUMBER PRIMARY KEY,
    name VARCHAR2(20),
    age NUMBER,
    mark1 NUMBER,
    mark2 NUMBER,
    mark3 NUMBER,
    total NUMBER
);

INSERT INTO Student VALUES (1, 'Aman', 26, 35, 40, 30, 0);
INSERT INTO Student VALUES (2, 'Simran', 22, 45, 42, 48, 0);
INSERT INTO Student VALUES (3, 'Rohit', 28, 20, 25, 18, 0);
INSERT INTO Student VALUES (4, 'Neha', 27, 38, 36, 41, 0);
INSERT INTO Student VALUES (5, 'Karan', 24, 30, 28, 33, 0);
INSERT INTO Student VALUES (6, 'Pooja', 29, 44, 47, 39, 0);
INSERT INTO Student VALUES (7, 'Vikas', 25, 26, 31, 29, 0);

/*
1. Using cursor, delete all records from Student where age < 25 and insert them into
another table Student_Minor.
*/
CREATE TABLE Student_Minor AS SELECT * FROM Student WHERE 1 = 2;

DECLARE
    CURSOR c IS SELECT * FROM Student WHERE age < 25;
BEGIN
    FOR rec IN c LOOP
        INSERT INTO Student_Minor VALUES (rec.rollno, rec.name, rec.age, rec.mark1, rec.mark2, rec.mark3, rec.total);
        DELETE FROM Student WHERE rollno = rec.rollno;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Records moved to Student_Minor');
END;
/

-- 2. Using cursor, find the total marks of each student and update the total column.
DECLARE
    CURSOR c IS SELECT rollno, mark1, mark2, mark3 FROM Student;
BEGIN
    FOR rec IN c LOOP
        UPDATE Student SET total = rec.mark1 + rec.mark2 + rec.mark3 WHERE rollno = rec.rollno;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Total updated for all students');
END;
/

/*
3. Using cursor, find how many students have total marks greater than 90 and display their
details.
*/
DECLARE
    CURSOR c IS SELECT * FROM Student WHERE total > 90;
    cnt NUMBER := 0;
BEGIN
    FOR rec IN c LOOP
        cnt := cnt + 1;
        DBMS_OUTPUT.PUT_LINE(rec.rollno || '  ' || rec.name || '  ' || rec.age || '  ' || rec.total);
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Number of students with total > 90 : ' || cnt);
END;
/

/*
4. Using cursor, find the highest and lowest marks and display the corresponding student's
details.
*/
DECLARE
    CURSOR c IS SELECT * FROM Student;
    high Student%ROWTYPE;
    low Student%ROWTYPE;
    first BOOLEAN := TRUE;
BEGIN
    FOR rec IN c LOOP
        IF first THEN
            high := rec;
            low := rec;
            first := FALSE;
        END IF;
        IF rec.total > high.total THEN
            high := rec;
        END IF;
        IF rec.total < low.total THEN
            low := rec;
        END IF;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Highest : ' || high.rollno || '  ' || high.name || '  ' || high.total);
    DBMS_OUTPUT.PUT_LINE('Lowest  : ' || low.rollno || '  ' || low.name || '  ' || low.total);
END;
/

-- 5. Using cursor, find the average mark of all the students and display it.
DECLARE
    CURSOR c IS SELECT total FROM Student;
    s NUMBER := 0;
    cnt NUMBER := 0;
BEGIN
    FOR rec IN c LOOP
        s := s + rec.total;
        cnt := cnt + 1;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Average marks : ' || ROUND(s / cnt, 2));
END;
/

/*
6. Stored procedure using a parameterized cursor to display the student details whose
rollno is passed as a parameter.
*/
CREATE OR REPLACE PROCEDURE show_student (r IN NUMBER) IS
    CURSOR c (p_roll NUMBER) IS SELECT * FROM Student WHERE rollno = p_roll;
BEGIN
    FOR rec IN c(r) LOOP
        DBMS_OUTPUT.PUT_LINE('Rollno : ' || rec.rollno);
        DBMS_OUTPUT.PUT_LINE('Name   : ' || rec.name);
        DBMS_OUTPUT.PUT_LINE('Age    : ' || rec.age);
        DBMS_OUTPUT.PUT_LINE('Marks  : ' || rec.mark1 || ', ' || rec.mark2 || ', ' || rec.mark3);
        DBMS_OUTPUT.PUT_LINE('Total  : ' || rec.total);
    END LOOP;
END;
/

BEGIN
    show_student(&rollno);
END;
/

-- Create table EMP (empno, ename, job, sal, deptno) for Q7 - Q10
CREATE TABLE Emp (
    empno NUMBER(4) PRIMARY KEY,
    ename VARCHAR2(20),
    job VARCHAR2(15),
    sal NUMBER(8,2),
    deptno NUMBER(3)
);

INSERT INTO Emp VALUES (101, 'Raj', 'MANAGER', 5000, 10);
INSERT INTO Emp VALUES (102, 'Simran', 'CLERK', 1800, 20);
INSERT INTO Emp VALUES (103, 'Aman', 'ANALYST', 3500, 10);
INSERT INTO Emp VALUES (104, 'Neha', 'SALESMAN', 2500, 30);
INSERT INTO Emp VALUES (105, 'Rohit', 'CLERK', 1500, 20);
INSERT INTO Emp VALUES (106, 'Karan', 'ANALYST', 4200, 30);

-- 7. Demonstrate %TYPE and %ROWTYPE to display details of employees in EMP table.
DECLARE
    CURSOR c IS SELECT * FROM Emp;
    v_emp Emp%ROWTYPE;
    v_name Emp.ename%TYPE;
    v_sal Emp.sal%TYPE;
BEGIN
    OPEN c;
    LOOP
        FETCH c INTO v_emp;
        EXIT WHEN c%NOTFOUND;
        v_name := v_emp.ename;
        v_sal := v_emp.sal;
        DBMS_OUTPUT.PUT_LINE(v_emp.empno || '  ' || v_name || '  ' || v_emp.job || '  ' || v_sal || '  ' || v_emp.deptno);
    END LOOP;
    CLOSE c;
END;
/

/*
8. Stored function to display empno, ename and job of employees of a department using a
parameterized cursor (deptno passed as parameter).
*/
CREATE OR REPLACE FUNCTION dept_emps (d IN NUMBER) RETURN NUMBER IS
    CURSOR c (p_dept NUMBER) IS SELECT empno, ename, job FROM Emp WHERE deptno = p_dept;
    cnt NUMBER := 0;
BEGIN
    FOR rec IN c(d) LOOP
        DBMS_OUTPUT.PUT_LINE(rec.empno || '  ' || rec.ename || '  ' || rec.job);
        cnt := cnt + 1;
    END LOOP;
    RETURN cnt;
END;
/

DECLARE
    n NUMBER;
BEGIN
    n := dept_emps(&deptno);
    DBMS_OUTPUT.PUT_LINE('Total employees : ' || n);
END;
/

/*
9. Local function to display the employee number and name of the top 'n' highest-paid
employees using parameterized cursor.
*/
DECLARE
    x NUMBER;
    FUNCTION top_n (n NUMBER) RETURN NUMBER IS
        CURSOR c (p_n NUMBER) IS SELECT * FROM (SELECT empno, ename, sal FROM Emp ORDER BY sal DESC) WHERE ROWNUM <= p_n;
    BEGIN
        FOR rec IN c(n) LOOP
            DBMS_OUTPUT.PUT_LINE(rec.empno || '  ' || rec.ename || '  ' || rec.sal);
        END LOOP;
        RETURN n;
    END;
BEGIN
    x := top_n(&n);
END;
/

/*
10. Local procedure to calculate the total salary of the first 'n' records of EMP table
using parameterized cursor.
*/
DECLARE
    t NUMBER;
    PROCEDURE first_n_total (n IN NUMBER, total OUT NUMBER) IS
        CURSOR c (p_n NUMBER) IS SELECT * FROM (SELECT sal FROM Emp ORDER BY empno) WHERE ROWNUM <= p_n;
    BEGIN
        total := 0;
        FOR rec IN c(n) LOOP
            total := total + rec.sal;
        END LOOP;
    END;
BEGIN
    first_n_total(&n, t);
    DBMS_OUTPUT.PUT_LINE('Total salary : ' || t);
END;
/

-- 11. Demonstrate the exceptions: When Too Many Rows, When No Data Found, When Others.
DECLARE
    v_name Emp.ename%TYPE;
    v_num NUMBER;
BEGIN
    BEGIN
        SELECT ename INTO v_name FROM Emp WHERE deptno = 10;
    EXCEPTION
        WHEN TOO_MANY_ROWS THEN
            DBMS_OUTPUT.PUT_LINE('Too many rows : query returned more than one row');
    END;

    BEGIN
        SELECT ename INTO v_name FROM Emp WHERE empno = 999;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('No data found : no employee with empno 999');
    END;

    BEGIN
        v_num := 10 / 0;
    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Others : ' || SQLERRM);
    END;
END;
/

-- 12. Demonstrate User Defined Exceptions.
DECLARE
    v_sal Emp.sal%TYPE;
    low_salary EXCEPTION;
BEGIN
    SELECT sal INTO v_sal FROM Emp WHERE empno = &empno;
    IF v_sal < 2000 THEN
        RAISE low_salary;
    END IF;
    DBMS_OUTPUT.PUT_LINE('Salary is ' || v_sal);
EXCEPTION
    WHEN low_salary THEN
        DBMS_OUTPUT.PUT_LINE('User defined exception : salary ' || v_sal || ' is less than 2000');
END;
/
