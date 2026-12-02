-- Create tables DEPT (DEPTNO, DNAME) and EMP (ENO, ENAME, JOB, AGE, SALARY, COMMISSION, DEPTNO)
CREATE TABLE Dept (
    deptno NUMBER(3) PRIMARY KEY,
    dname VARCHAR2(15)
);

CREATE TABLE Emp (
    eno NUMBER(4),
    ename VARCHAR2(20),
    job VARCHAR2(15),
    age NUMBER(3),
    salary NUMBER(8,2),
    commission NUMBER(8,2),
    deptno NUMBER(3)
);

INSERT INTO Dept VALUES (10, 'Acc');
INSERT INTO Dept VALUES (20, 'Sales');
INSERT INTO Dept VALUES (30, 'comp');

INSERT INTO Emp VALUES (1, 'Raj', 'MANAGER', 35, 50000, 5000, 10);
INSERT INTO Emp VALUES (2, 'Simran', 'CLERK', 28, 20000, NULL, 20);
INSERT INTO Emp VALUES (3, 'Aman', 'ANALYST', 30, 40000, 2000, 10);
INSERT INTO Emp VALUES (4, 'Neha', 'SALESMAN', 26, 25000, 3000, 30);
INSERT INTO Emp VALUES (5, 'Rohit', 'CLERK', 27, 18000, NULL, 20);

CREATE TABLE Emp_Old AS SELECT * FROM Emp WHERE 1 = 2;

-- 1. Trigger on EMP which stores each deleted record in another table EMP_OLD.
CREATE OR REPLACE TRIGGER trg_emp_old
AFTER DELETE ON Emp
FOR EACH ROW
BEGIN
    INSERT INTO Emp_Old VALUES (:OLD.eno, :OLD.ename, :OLD.job, :OLD.age, :OLD.salary, :OLD.commission, :OLD.deptno);
END;
/

DELETE FROM Emp WHERE eno = 5;

SELECT * FROM Emp_Old;

-- 2. Trigger on EMP verifying that no employee is under 25 while entering the details.
CREATE OR REPLACE TRIGGER trg_age_check
BEFORE INSERT ON Emp
FOR EACH ROW
BEGIN
    IF :NEW.age < 25 THEN
        RAISE_APPLICATION_ERROR(-20001, 'Employee age must not be under 25');
    END IF;
END;
/

INSERT INTO Emp (eno, ename, job, age, salary, deptno) VALUES (6, 'Karan', 'CLERK', 22, 22000, 20);

INSERT INTO Emp (eno, ename, job, age, salary, deptno) VALUES (6, 'Karan', 'CLERK', 30, 22000, 20);

-- 3. Trigger on EMP which verifies that updated salary is not less than old salary.
CREATE OR REPLACE TRIGGER trg_salary_check
BEFORE UPDATE OF salary ON Emp
FOR EACH ROW
BEGIN
    IF :NEW.salary < :OLD.salary THEN
        RAISE_APPLICATION_ERROR(-20002, 'Updated salary cannot be less than old salary');
    END IF;
END;
/

UPDATE Emp SET salary = 15000 WHERE eno = 2;

UPDATE Emp SET salary = 23000 WHERE eno = 2;

-- 4. Example of a statement-level trigger.
CREATE OR REPLACE TRIGGER trg_statement_level
AFTER INSERT OR UPDATE OR DELETE ON Emp
BEGIN
    DBMS_OUTPUT.PUT_LINE('Statement level trigger fired on EMP table');
END;
/

UPDATE Emp SET salary = salary + 1000 WHERE deptno = 10;

-- 5. Trigger on EMP to convert ENAME to uppercase for INSERT and UPDATE statements.
CREATE OR REPLACE TRIGGER trg_upper_name
BEFORE INSERT OR UPDATE OF ename ON Emp
FOR EACH ROW
BEGIN
    :NEW.ename := UPPER(:NEW.ename);
END;
/

INSERT INTO Emp VALUES (7, 'vikas', 'ANALYST', 28, 30000, 1000, 30);

SELECT * FROM Emp;

-- 6. Trigger on EMP which shows the old and new values of ENAME after every update of ENAME.
CREATE OR REPLACE TRIGGER trg_show_name
AFTER UPDATE OF ename ON Emp
FOR EACH ROW
BEGIN
    DBMS_OUTPUT.PUT_LINE('Old name : ' || :OLD.ename);
    DBMS_OUTPUT.PUT_LINE('New name : ' || :NEW.ename);
END;
/

UPDATE Emp SET ename = 'Rahul' WHERE eno = 6;

-- 7. Trigger to ensure that an employee's commission cannot be greater than his salary.
CREATE OR REPLACE TRIGGER trg_comm_check
BEFORE INSERT OR UPDATE ON Emp
FOR EACH ROW
BEGIN
    IF :NEW.commission > :NEW.salary THEN
        RAISE_APPLICATION_ERROR(-20003, 'Commission cannot be greater than salary');
    END IF;
END;
/

UPDATE Emp SET commission = 60000 WHERE eno = 1;

-- 8. Trigger so that no operation can be performed on the EMP table on Sunday.
CREATE OR REPLACE TRIGGER trg_no_sunday
BEFORE INSERT OR UPDATE OR DELETE ON Emp
BEGIN
    IF TO_CHAR(SYSDATE, 'DY', 'NLS_DATE_LANGUAGE = ENGLISH') = 'SUN' THEN
        RAISE_APPLICATION_ERROR(-20004, 'No operation allowed on EMP table on Sunday');
    END IF;
END;
/

SELECT TO_CHAR(SYSDATE, 'DAY') FROM DUAL;

UPDATE Emp SET job = 'SR CLERK' WHERE eno = 2;

-- 9. Trigger to implement the primary key constraint on column ENO of EMP.
CREATE OR REPLACE TRIGGER trg_pk_eno
BEFORE INSERT ON Emp
FOR EACH ROW
DECLARE
    cnt NUMBER;
BEGIN
    IF :NEW.eno IS NULL THEN
        RAISE_APPLICATION_ERROR(-20005, 'ENO cannot be NULL');
    END IF;
    SELECT COUNT(*) INTO cnt FROM Emp WHERE eno = :NEW.eno;
    IF cnt > 0 THEN
        RAISE_APPLICATION_ERROR(-20006, 'Duplicate ENO, primary key violated');
    END IF;
END;
/

INSERT INTO Emp VALUES (1, 'Arjun', 'CLERK', 29, 21000, NULL, 20);

INSERT INTO Emp VALUES (NULL, 'Arjun', 'CLERK', 29, 21000, NULL, 20);

/*
10. Trigger to implement a foreign key constraint on DEPTNO of EMP which refers to DEPTNO
of DEPT.
*/
CREATE OR REPLACE TRIGGER trg_fk_deptno
BEFORE INSERT OR UPDATE OF deptno ON Emp
FOR EACH ROW
DECLARE
    cnt NUMBER;
BEGIN
    IF :NEW.deptno IS NOT NULL THEN
        SELECT COUNT(*) INTO cnt FROM Dept WHERE deptno = :NEW.deptno;
        IF cnt = 0 THEN
            RAISE_APPLICATION_ERROR(-20007, 'Deptno does not exist in DEPT table');
        END IF;
    END IF;
END;
/

INSERT INTO Emp VALUES (8, 'Pooja', 'CLERK', 29, 21000, NULL, 99);

INSERT INTO Emp VALUES (8, 'Pooja', 'CLERK', 29, 21000, NULL, 30);
