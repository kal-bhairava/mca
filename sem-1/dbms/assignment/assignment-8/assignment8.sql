-- Create tables Sailors, Boats and Reserves
CREATE TABLE Sailors (
    sid NUMBER(5) PRIMARY KEY,
    sname VARCHAR2(20),
    rating NUMBER(3),
    age NUMBER(4,1)
);

CREATE TABLE Boats (
    bid NUMBER(5) PRIMARY KEY,
    bname VARCHAR2(20),
    color VARCHAR2(10)
);

CREATE TABLE Reserves (
    sid NUMBER(5) REFERENCES Sailors(sid),
    bid NUMBER(5) REFERENCES Boats(bid),
    day DATE
);

-- Insert records (Sailors)
INSERT INTO Sailors VALUES (22, 'Dustin', 7, 45.0);
INSERT INTO Sailors VALUES (29, 'Brutus', 1, 33.0);
INSERT INTO Sailors VALUES (31, 'Lubber', 8, 55.5);
INSERT INTO Sailors VALUES (32, 'Andy', 8, 25.5);
INSERT INTO Sailors VALUES (58, 'Rusty', 10, 35.0);
INSERT INTO Sailors VALUES (64, 'Horatio', 7, 35.0);
INSERT INTO Sailors VALUES (71, 'Zorba', 10, 16.0);
INSERT INTO Sailors VALUES (74, 'Horatio', 9, 35.0);
INSERT INTO Sailors VALUES (85, 'Art', 3, 25.5);
INSERT INTO Sailors VALUES (95, 'Bob', 3, 63.5);

-- Insert records (Boats)
INSERT INTO Boats VALUES (101, 'Interlake', 'blue');
INSERT INTO Boats VALUES (102, 'Interlake', 'red');
INSERT INTO Boats VALUES (103, 'Clipper', 'green');
INSERT INTO Boats VALUES (104, 'Marine', 'red');

-- Insert records (Reserves)
INSERT INTO Reserves VALUES (22, 101, TO_DATE('10/10/1998', 'MM/DD/YYYY'));
INSERT INTO Reserves VALUES (22, 102, TO_DATE('10/10/1998', 'MM/DD/YYYY'));
INSERT INTO Reserves VALUES (22, 103, TO_DATE('10/08/1998', 'MM/DD/YYYY'));
INSERT INTO Reserves VALUES (22, 104, TO_DATE('10/07/1998', 'MM/DD/YYYY'));
INSERT INTO Reserves VALUES (31, 102, TO_DATE('11/10/1998', 'MM/DD/YYYY'));
INSERT INTO Reserves VALUES (31, 103, TO_DATE('11/06/1998', 'MM/DD/YYYY'));
INSERT INTO Reserves VALUES (31, 104, TO_DATE('11/12/1998', 'MM/DD/YYYY'));
INSERT INTO Reserves VALUES (64, 101, TO_DATE('09/05/1998', 'MM/DD/YYYY'));
INSERT INTO Reserves VALUES (64, 102, TO_DATE('09/08/1998', 'MM/DD/YYYY'));
INSERT INTO Reserves VALUES (74, 103, TO_DATE('09/08/1998', 'MM/DD/YYYY'));

-- Q1. Find the names of sailors who have reserved a red or a green boat.
SELECT DISTINCT s.sname FROM Sailors s, Reserves r, Boats b WHERE s.sid = r.sid AND r.bid = b.bid AND (b.color = 'red' OR b.color = 'green');

-- Q2. Find the names of sailors who have reserved both a red and a green boat.
SELECT s.sname FROM Sailors s WHERE s.sid IN (SELECT r.sid FROM Reserves r, Boats b WHERE r.bid = b.bid AND b.color = 'red') AND s.sid IN (SELECT r.sid FROM Reserves r, Boats b WHERE r.bid = b.bid AND b.color = 'green');

-- Q3. Find the names of sailors who have reserved boat 103
SELECT s.sname FROM Sailors s, Reserves r WHERE s.sid = r.sid AND r.bid = 103;

-- Q4. Find the names of sailors who have reserved a red boat.
SELECT DISTINCT s.sname FROM Sailors s, Reserves r, Boats b WHERE s.sid = r.sid AND r.bid = b.bid AND b.color = 'red';

-- Q5. Find the names of sailors who have NOT reserved a red boat.
SELECT s.sname FROM Sailors s WHERE s.sid NOT IN (SELECT r.sid FROM Reserves r, Boats b WHERE r.bid = b.bid AND b.color = 'red');

-- Q6. Find the names of sailors who have reserved at least one boat.
SELECT s.sname FROM Sailors s WHERE s.sid IN (SELECT r.sid FROM Reserves r);

-- Q7. Find sailors whose rating is better than some sailor called Horatio.
SELECT * FROM Sailors WHERE rating > ANY (SELECT rating FROM Sailors WHERE sname = 'Horatio');

-- Q8. Find sailors whose rating is better than every sailor called Horatio.
SELECT * FROM Sailors WHERE rating > ALL (SELECT rating FROM Sailors WHERE sname = 'Horatio');

-- Q9. Find the sailors with the highest rating.
SELECT * FROM Sailors WHERE rating = (SELECT MAX(rating) FROM Sailors);

-- Q10. Find the names of sailors who have reserved all boats.
SELECT s.sname FROM Sailors s WHERE NOT EXISTS (SELECT b.bid FROM Boats b WHERE NOT EXISTS (SELECT r.bid FROM Reserves r WHERE r.bid = b.bid AND r.sid = s.sid));
