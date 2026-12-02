-- Create table EMP (eno, ename, bp, da, hra, total) with total NULL for all employees
CREATE TABLE Emp (
    eno NUMBER(4) PRIMARY KEY,
    ename VARCHAR2(20),
    bp NUMBER(8,2),
    da NUMBER(8,2),
    hra NUMBER(8,2),
    total NUMBER(10,2)
);

INSERT INTO Emp VALUES (1, 'Raj', 20000, 5000, 3000, NULL);
INSERT INTO Emp VALUES (2, 'Simran', 25000, 6000, 4000, NULL);
INSERT INTO Emp VALUES (3, 'Aman', 18000, 4500, 2500, NULL);
INSERT INTO Emp VALUES (4, 'Neha', 30000, 7000, 5000, NULL);
INSERT INTO Emp VALUES (5, 'Rohit', 22000, 5500, 3500, NULL);

/*
1. Stored procedure that accepts eno, computes total = bp + da + hra, sends it to the main
block for printing and updates it in the emp table.
*/
CREATE OR REPLACE PROCEDURE calc_total (p_eno IN NUMBER, p_total OUT NUMBER) IS
BEGIN
    SELECT bp + da + hra INTO p_total FROM Emp WHERE eno = p_eno;
    UPDATE Emp SET total = p_total WHERE eno = p_eno;
END;
/

DECLARE
    t NUMBER;
BEGIN
    calc_total(&eno, t);
    DBMS_OUTPUT.PUT_LINE('Total = ' || t);
END;
/

/*
2. Local function that accepts a number, computes its factorial and sends it to the main
block for printing.
*/
DECLARE
    n NUMBER := &n;
    FUNCTION fact (x NUMBER) RETURN NUMBER IS
        f NUMBER := 1;
    BEGIN
        FOR i IN 1..x LOOP
            f := f * i;
        END LOOP;
        RETURN f;
    END;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Factorial of ' || n || ' is ' || fact(n));
END;
/

-- 3. Stored procedure that accepts a number and prints whether it is positive, negative or zero.
CREATE OR REPLACE PROCEDURE check_number (n IN NUMBER) IS
BEGIN
    IF n > 0 THEN
        DBMS_OUTPUT.PUT_LINE(n || ' is positive');
    ELSIF n < 0 THEN
        DBMS_OUTPUT.PUT_LINE(n || ' is negative');
    ELSE
        DBMS_OUTPUT.PUT_LINE(n || ' is zero');
    END IF;
END;
/

BEGIN
    check_number(&n);
END;
/

/*
4. Stored function that finds the sum of elements from 1 to n and sends the result to the
main block.
*/
CREATE OR REPLACE FUNCTION sum_n (n IN NUMBER) RETURN NUMBER IS
    s NUMBER := 0;
BEGIN
    FOR i IN 1..n LOOP
        s := s + i;
    END LOOP;
    RETURN s;
END;
/

DECLARE
    n NUMBER := &n;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Sum from 1 to ' || n || ' is ' || sum_n(n));
END;
/

/*
5. Local procedure that accepts two ranges n1 and n2, finds the sum and average of
elements between these ranges and returns the result to the main block.
*/
DECLARE
    n1 NUMBER := &n1;
    n2 NUMBER := &n2;
    s NUMBER;
    a NUMBER;
    PROCEDURE range_sum_avg (x IN NUMBER, y IN NUMBER, total OUT NUMBER, average OUT NUMBER) IS
    BEGIN
        total := 0;
        FOR i IN x..y LOOP
            total := total + i;
        END LOOP;
        average := total / (y - x + 1);
    END;
BEGIN
    range_sum_avg(n1, n2, s, a);
    DBMS_OUTPUT.PUT_LINE('Sum = ' || s);
    DBMS_OUTPUT.PUT_LINE('Average = ' || a);
END;
/

/*
6. Recursive function to display 'hello world' 10 times. The function accepts the string
as input from the main block.
*/
DECLARE
    x NUMBER;
    FUNCTION show (str VARCHAR2, n NUMBER) RETURN NUMBER IS
    BEGIN
        IF n > 10 THEN
            RETURN 0;
        END IF;
        DBMS_OUTPUT.PUT_LINE(str);
        RETURN show(str, n + 1);
    END;
BEGIN
    x := show('hello world', 1);
END;
/

-- Create table student (rollno, name, sub_id, mark1, mark2, mark3) for Q7 - Q10
CREATE TABLE Student (
    rollno NUMBER PRIMARY KEY,
    name VARCHAR2(30),
    sub_id NUMBER,
    mark1 NUMBER,
    mark2 NUMBER,
    mark3 NUMBER
);

INSERT INTO Student VALUES (1, 'Aman', 101, 78, 85, 69);
INSERT INTO Student VALUES (2, 'Simran', 102, 91, 88, 94);
INSERT INTO Student VALUES (3, 'Rohit', 101, 55, 62, 48);
INSERT INTO Student VALUES (4, 'Neha', 103, 83, 79, 90);
INSERT INTO Student VALUES (5, 'Karan', 102, 67, 71, 74);

/*
7. Stored procedure 'p1' which accepts rollno, finds the sum of the three subject marks in
'total' and sends it to the main block.
*/
CREATE OR REPLACE PROCEDURE p1 (r IN NUMBER, total OUT NUMBER) IS
BEGIN
    SELECT mark1 + mark2 + mark3 INTO total FROM Student WHERE rollno = r;
END;
/

DECLARE
    total NUMBER;
BEGIN
    p1(&rollno, total);
    DBMS_OUTPUT.PUT_LINE('Total marks = ' || total);
END;
/

/*
8. Local function 'fun2' which calls 'p1', finds the average of the total marks in 'avg'
and sends it to the main block.
*/
DECLARE
    result NUMBER;
    FUNCTION fun2 (r NUMBER) RETURN NUMBER IS
        total NUMBER;
        avg NUMBER;
    BEGIN
        p1(r, total);
        avg := total / 3;
        RETURN avg;
    END;
BEGIN
    result := fun2(&rollno);
    DBMS_OUTPUT.PUT_LINE('Average marks = ' || ROUND(result, 2));
END;
/

/*
9. Stored function 'fun3' which accepts rollno and returns the highest marks among the
three subjects.
*/
CREATE OR REPLACE FUNCTION fun3 (r IN NUMBER) RETURN NUMBER IS
    m NUMBER;
BEGIN
    SELECT GREATEST(mark1, mark2, mark3) INTO m FROM Student WHERE rollno = r;
    RETURN m;
END;
/

BEGIN
    DBMS_OUTPUT.PUT_LINE('Highest marks = ' || fun3(&rollno));
END;
/

/*
10. Local procedure 'p2' which calls 'p1', receives the total and sends the three subject
marks and total to the main block for printing.
*/
DECLARE
    m1 NUMBER;
    m2 NUMBER;
    m3 NUMBER;
    t NUMBER;
    PROCEDURE p2 (r IN NUMBER, a OUT NUMBER, b OUT NUMBER, c OUT NUMBER, total OUT NUMBER) IS
    BEGIN
        p1(r, total);
        SELECT mark1, mark2, mark3 INTO a, b, c FROM Student WHERE rollno = r;
    END;
BEGIN
    p2(&rollno, m1, m2, m3, t);
    DBMS_OUTPUT.PUT_LINE('Mark1 = ' || m1);
    DBMS_OUTPUT.PUT_LINE('Mark2 = ' || m2);
    DBMS_OUTPUT.PUT_LINE('Mark3 = ' || m3);
    DBMS_OUTPUT.PUT_LINE('Total = ' || t);
END;
/
