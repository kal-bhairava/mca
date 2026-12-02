-- 1) WAP to find the greatest of three numbers.
DECLARE
    a NUMBER := &a;
    b NUMBER := &b;
    c NUMBER := &c;
BEGIN
    IF a > b AND a > c THEN
        DBMS_OUTPUT.PUT_LINE('Greatest number is ' || a);
    ELSIF b > c THEN
        DBMS_OUTPUT.PUT_LINE('Greatest number is ' || b);
    ELSE
        DBMS_OUTPUT.PUT_LINE('Greatest number is ' || c);
    END IF;
END;
/

-- 2) WAP to check whether number is odd or even.
DECLARE
    n NUMBER := &n;
BEGIN
    IF MOD(n, 2) = 0 THEN
        DBMS_OUTPUT.PUT_LINE(n || ' is even');
    ELSE
        DBMS_OUTPUT.PUT_LINE(n || ' is odd');
    END IF;
END;
/

-- 3) WAP to find the grade. (Marks > 80 A, > 70 B, > 50 C, > 40 D, < 40 E)
DECLARE
    marks NUMBER := &marks;
BEGIN
    IF marks > 80 THEN
        DBMS_OUTPUT.PUT_LINE('A grade');
    ELSIF marks > 70 THEN
        DBMS_OUTPUT.PUT_LINE('B grade');
    ELSIF marks > 50 THEN
        DBMS_OUTPUT.PUT_LINE('C grade');
    ELSIF marks > 40 THEN
        DBMS_OUTPUT.PUT_LINE('D grade');
    ELSE
        DBMS_OUTPUT.PUT_LINE('E grade');
    END IF;
END;
/

-- 4) WAP to print the table of a given number. (use for loop)
DECLARE
    n NUMBER := &n;
BEGIN
    FOR i IN 1..10 LOOP
        DBMS_OUTPUT.PUT_LINE(n || ' x ' || i || ' = ' || n * i);
    END LOOP;
END;
/

-- 5) WAP to find out the factorial of a given number. (use while loop)
DECLARE
    n NUMBER := &n;
    i NUMBER := 1;
    fact NUMBER := 1;
BEGIN
    WHILE i <= n LOOP
        fact := fact * i;
        i := i + 1;
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Factorial of ' || n || ' is ' || fact);
END;
/

-- 6) WAP to find out the Fibonacci series.
DECLARE
    n NUMBER := &n;
    a NUMBER := 0;
    b NUMBER := 1;
    c NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE(a);
    DBMS_OUTPUT.PUT_LINE(b);
    FOR i IN 3..n LOOP
        c := a + b;
        DBMS_OUTPUT.PUT_LINE(c);
        a := b;
        b := c;
    END LOOP;
END;
/

-- 7) WAP to find the reverse of a number
DECLARE
    n NUMBER := &n;
    rev NUMBER := 0;
    r NUMBER;
BEGIN
    WHILE n > 0 LOOP
        r := MOD(n, 10);
        rev := rev * 10 + r;
        n := TRUNC(n / 10);
    END LOOP;
    DBMS_OUTPUT.PUT_LINE('Reverse is ' || rev);
END;
/

/*
8) Write PL/SQL block that performs addition (+), subtraction (-), multiplication (*) and
division (/) of two numbers as choice by the user.
*/
DECLARE
    a NUMBER := &a;
    b NUMBER := &b;
    ch CHAR(1) := '&ch';
BEGIN
    IF ch = '+' THEN
        DBMS_OUTPUT.PUT_LINE('Addition = ' || (a + b));
    ELSIF ch = '-' THEN
        DBMS_OUTPUT.PUT_LINE('Subtraction = ' || (a - b));
    ELSIF ch = '*' THEN
        DBMS_OUTPUT.PUT_LINE('Multiplication = ' || (a * b));
    ELSIF ch = '/' THEN
        DBMS_OUTPUT.PUT_LINE('Division = ' || (a / b));
    ELSE
        DBMS_OUTPUT.PUT_LINE('Invalid choice');
    END IF;
END;
/

-- 9) Write PL/SQL block to print 5, 10, 15, 20 by using For Loop.
BEGIN
    FOR i IN 1..4 LOOP
        DBMS_OUTPUT.PUT_LINE(i * 5);
    END LOOP;
END;
/

/*
10) Write PL/SQL block to display welcome message like good morning, good afternoon, good
night depending on system time.
*/
DECLARE
    h NUMBER := TO_NUMBER(TO_CHAR(SYSDATE, 'HH24'));
BEGIN
    DBMS_OUTPUT.PUT_LINE('Current time is ' || TO_CHAR(SYSDATE, 'HH:MI AM'));
    IF h < 12 THEN
        DBMS_OUTPUT.PUT_LINE('Good Morning');
    ELSIF h < 17 THEN
        DBMS_OUTPUT.PUT_LINE('Good Afternoon');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Good Night');
    END IF;
END;
/
