-- 1. Display the system date
SELECT SYSDATE FROM DUAL;

-- 2. Display current day
SELECT TO_CHAR(SYSDATE, 'DAY') FROM DUAL;

-- 3. Display current month and spell out year
SELECT TO_CHAR(SYSDATE, 'MONTH YEAR') FROM DUAL;

-- 4. Display spell out current date
SELECT TO_CHAR(SYSDATE, 'Ddspth Month Year') FROM DUAL;

-- 5. Check whether it is AM or PM right now
SELECT TO_CHAR(SYSDATE, 'AM') FROM DUAL;

-- 6. Display the date of next Friday
SELECT NEXT_DAY(SYSDATE, 'FRIDAY') FROM DUAL;

-- 7. Round the system date on month
SELECT ROUND(SYSDATE, 'MONTH') FROM DUAL;

-- 8. Truncate the system date on month
SELECT TRUNC(SYSDATE, 'MONTH') FROM DUAL;

-- 9. Round the system date on year
SELECT ROUND(SYSDATE, 'YEAR') FROM DUAL;

-- 10. Truncate the system date on year
SELECT TRUNC(SYSDATE, 'YEAR') FROM DUAL;

-- 11. Find the day after three days
SELECT SYSDATE + 3 FROM DUAL;

-- 12. Create an EMP table (Empno number, Name Varchar2(20), date_of_joining date)
CREATE TABLE Emp (
    Empno NUMBER,
    Name VARCHAR2(20),
    date_of_joining DATE
);

INSERT INTO Emp VALUES (1, 'Raj', TO_DATE('30-11-2026', 'DD-MM-YYYY'));
INSERT INTO Emp VALUES (2, 'Simran', TO_DATE('01-12-2026', 'DD-MM-YYYY'));
INSERT INTO Emp VALUES (3, 'Aman', TO_DATE('06-01-2025', 'DD-MM-YYYY'));
INSERT INTO Emp VALUES (4, 'Neha', TO_DATE('10-08-2019', 'DD-MM-YYYY'));
INSERT INTO Emp VALUES (5, 'Rohit', TO_DATE('20-11-2026', 'DD-MM-YYYY'));

-- 13. Display day of date of joining column
SELECT Name, date_of_joining, TO_CHAR(date_of_joining, 'DAY') FROM Emp;

-- 14. Display those employees who join the company on Monday
SELECT * FROM Emp WHERE TO_CHAR(date_of_joining, 'DY') = 'MON';

-- 15. Display those employees who join the company this month
SELECT * FROM Emp WHERE TO_CHAR(date_of_joining, 'MM-YYYY') = TO_CHAR(SYSDATE, 'MM-YYYY');

-- 16. Display those employees who join the company in last 30 days
SELECT * FROM Emp WHERE date_of_joining >= SYSDATE - 30;

/*
17. Create a table Train having four columns (TrainNo Number (6) primary key, date of
departure, time of departure, time of arrival)
*/
CREATE TABLE Train (
    TrainNo NUMBER(6) PRIMARY KEY,
    DepDate DATE,
    DepTime DATE,
    ArrTime DATE
);

-- 18. Insert five records into the table Train.
INSERT INTO Train VALUES (12001, TO_DATE('05-12-2026', 'DD-MM-YYYY'), TO_DATE('05-12-2026 06:30', 'DD-MM-YYYY HH24:MI'), TO_DATE('05-12-2026 11:45', 'DD-MM-YYYY HH24:MI'));
INSERT INTO Train VALUES (12002, TO_DATE('05-12-2026', 'DD-MM-YYYY'), TO_DATE('05-12-2026 09:15', 'DD-MM-YYYY HH24:MI'), TO_DATE('05-12-2026 14:20', 'DD-MM-YYYY HH24:MI'));
INSERT INTO Train VALUES (12003, TO_DATE('06-12-2026', 'DD-MM-YYYY'), TO_DATE('06-12-2026 13:00', 'DD-MM-YYYY HH24:MI'), TO_DATE('06-12-2026 19:30', 'DD-MM-YYYY HH24:MI'));
INSERT INTO Train VALUES (12004, TO_DATE('07-12-2026', 'DD-MM-YYYY'), TO_DATE('07-12-2026 04:10', 'DD-MM-YYYY HH24:MI'), TO_DATE('07-12-2026 08:50', 'DD-MM-YYYY HH24:MI'));
INSERT INTO Train VALUES (12005, TRUNC(SYSDATE), SYSDATE + 30/1440, SYSDATE + 5/24);

-- 19. Display all the records
SELECT * FROM Train;

-- 20. Display the time values inserted in the columns
SELECT TrainNo, TO_CHAR(DepTime, 'HH:MI:SS AM'), TO_CHAR(ArrTime, 'HH:MI:SS AM') FROM Train;

-- 21. Display those trains which arrived on PM
SELECT TrainNo FROM Train WHERE TO_CHAR(ArrTime, 'AM') = 'PM';

-- 22. Display train number who are going to depart in next one hour.
SELECT TrainNo FROM Train WHERE DepTime BETWEEN SYSDATE AND SYSDATE + 1/24;
