-- Q1) 1. chr (n)
SELECT CHR(65) FROM DUAL;

-- Q1) 2. concat(char1,char2)
SELECT CONCAT('Data', 'Base') FROM DUAL;

-- Q1) 3. instr(string,char)
SELECT INSTR('ORACLE', 'C') FROM DUAL;

-- Q1) 4. length(n)
SELECT LENGTH('DATABASE') FROM DUAL;

-- Q1) 5. lpad(char1 ,n [,char2])
SELECT LPAD('SQL', 8, '*') FROM DUAL;

-- Q1) 6. ltrim(string [,char(s)])
SELECT LTRIM('xxxORACLE', 'x') FROM DUAL;

-- Q1) 7. rpad(char1 ,n [,char2])
SELECT RPAD('SQL', 8, '*') FROM DUAL;

-- Q1) 8. rtrim(string [,char(s)])
SELECT RTRIM('ORACLExxx', 'x') FROM DUAL;

-- Q1) 9. replace(char ,search_string , replacement_string)
SELECT REPLACE('JACK AND JUE', 'J', 'BL') FROM DUAL;

-- Q1) 10. substr(string ,position ,substring length)
SELECT SUBSTR('DATABASE', 5, 4) FROM DUAL;

-- Q1) 11. initcap(char)
SELECT INITCAP('hello world') FROM DUAL;

-- Q1) 12. lower(string)
SELECT LOWER('ORACLE') FROM DUAL;

-- Q1) 13. upper(string)
SELECT UPPER('oracle') FROM DUAL;

-- Q1) 14. translate(char ,from string ,to string)
SELECT TRANSLATE('HELLO', 'EL', 'ip') FROM DUAL;

-- Q1) 15. abs(n)
SELECT ABS(-25) FROM DUAL;

-- Q1) 16. ceil(n)
SELECT CEIL(14.2) FROM DUAL;

-- Q1) 17. cos(n)
SELECT COS(0) FROM DUAL;

-- Q1) 18. exp(n)
SELECT EXP(2) FROM DUAL;

-- Q1) 19. floor(n)
SELECT FLOOR(14.8) FROM DUAL;

-- Q1) 20. mod(m ,n)
SELECT MOD(17, 5) FROM DUAL;

-- Q1) 21. power(x ,y)
SELECT POWER(2, 5) FROM DUAL;

-- Q1) 22. round(x [,y])
SELECT ROUND(15.678, 2) FROM DUAL;

-- Q1) 23. sign(n)
SELECT SIGN(-12) FROM DUAL;

-- Q1) 24. sqrt(n)
SELECT SQRT(64) FROM DUAL;

-- Q1) 25. trunc(x ,n)
SELECT TRUNC(15.678, 1) FROM DUAL;

-- Q1) 26. sysdate
SELECT SYSDATE FROM DUAL;

-- Q1) 27. add_months(d ,n)
SELECT ADD_MONTHS(SYSDATE, 3) FROM DUAL;

-- Q1) 28. last_day()
SELECT LAST_DAY(SYSDATE) FROM DUAL;

-- Q1) 29. months_between(date1 ,date2)
SELECT MONTHS_BETWEEN(TO_DATE('01-12-2026', 'DD-MM-YYYY'), TO_DATE('01-01-2026', 'DD-MM-YYYY')) FROM DUAL;

-- Q1) 30. next_day(date ,char)
SELECT NEXT_DAY(SYSDATE, 'MONDAY') FROM DUAL;

-- Q1) 31. greatest(expr)
SELECT GREATEST(10, 45, 23, 8) FROM DUAL;

-- Q1) 32. least(expr)
SELECT LEAST(10, 45, 23, 8) FROM DUAL;

-- Q2) Display current time in hour : min : sec format
SELECT TO_CHAR(SYSDATE, 'HH24:MI:SS') FROM DUAL;

-- Q3) Display salary + commission of emp table
SELECT Ename, Salary + NVL(Commission, 0) FROM Emp;

-- Q4) Store any date value in hiredate column of table ?
ALTER TABLE Emp ADD HireDate DATE;

UPDATE Emp SET HireDate = TO_DATE('15-06-1985', 'DD-MM-YYYY') WHERE EmpNo = 101;
UPDATE Emp SET HireDate = TO_DATE('01-02-2026', 'DD-MM-YYYY') WHERE EmpNo = 102;
UPDATE Emp SET HireDate = TO_DATE('20-11-1985', 'DD-MM-YYYY') WHERE EmpNo = 103;
UPDATE Emp SET HireDate = TO_DATE('10-08-2019', 'DD-MM-YYYY') WHERE EmpNo = 104;
UPDATE Emp SET HireDate = TO_DATE('05-03-2026', 'DD-MM-YYYY') WHERE EmpNo = 105;

-- Q5) Display name of employee(s) who join the company in 1985 ?
SELECT Ename FROM Emp WHERE TO_CHAR(HireDate, 'YYYY') = '1985';

-- Q6) Display name of the employee(s) who join the company this year ?
SELECT Ename FROM Emp WHERE TO_CHAR(HireDate, 'YYYY') = TO_CHAR(SYSDATE, 'YYYY');
