-- 1) Create the above three tables and insert those records.
CREATE TABLE SalesPeople (
    Snum NUMBER(4) PRIMARY KEY,
    Sname VARCHAR2(15) UNIQUE,
    City VARCHAR2(15),
    Comm NUMBER(4,2)
);

CREATE TABLE Customers (
    Cnum NUMBER(4) PRIMARY KEY,
    Cname VARCHAR2(15),
    City VARCHAR2(15) NOT NULL,
    Snum NUMBER(4) REFERENCES SalesPeople(Snum)
);

CREATE TABLE Orders (
    Onum NUMBER(4) PRIMARY KEY,
    Amt NUMBER(8,2),
    Odate DATE,
    Cnum NUMBER(4) REFERENCES Customers(Cnum),
    Snum NUMBER(4) REFERENCES SalesPeople(Snum)
);

-- 1) Insert records (SalesPeople)
INSERT INTO SalesPeople VALUES (1001, 'Peel', 'London', 0.12);
INSERT INTO SalesPeople VALUES (1002, 'Serres', 'Sanjose', 0.13);
INSERT INTO SalesPeople VALUES (1004, 'Motika', 'London', 0.11);
INSERT INTO SalesPeople VALUES (1007, 'Rifkin', 'Barcelona', 0.15);
INSERT INTO SalesPeople VALUES (1003, 'Axelrod', 'New York', 0.10);

-- 1) Insert records (Customers)
INSERT INTO Customers VALUES (2001, 'Hoffman', 'London', 1001);
INSERT INTO Customers VALUES (2002, 'Giovanni', 'Rome', 1003);
INSERT INTO Customers VALUES (2003, 'Liu', 'Sanjose', 1002);
INSERT INTO Customers VALUES (2004, 'Grass', 'Berlin', 1002);
INSERT INTO Customers VALUES (2006, 'Clemens', 'London', 1001);
INSERT INTO Customers VALUES (2008, 'Cisneros', 'Sanjose', 1007);
INSERT INTO Customers VALUES (2007, 'Pereira', 'Rome', 1004);

-- 1) Insert records (Orders)
INSERT INTO Orders VALUES (3001, 18.69, TO_DATE('03-10-1990', 'DD-MM-YYYY'), 2008, 1007);
INSERT INTO Orders VALUES (3003, 767.19, TO_DATE('03-10-1990', 'DD-MM-YYYY'), 2001, 1001);
INSERT INTO Orders VALUES (3002, 1900.10, TO_DATE('03-10-1990', 'DD-MM-YYYY'), 2007, 1004);
INSERT INTO Orders VALUES (3005, 5160.45, TO_DATE('03-10-1990', 'DD-MM-YYYY'), 2003, 1002);
INSERT INTO Orders VALUES (3006, 1098.16, TO_DATE('03-10-1990', 'DD-MM-YYYY'), 2008, 1007);
INSERT INTO Orders VALUES (3009, 1713.23, TO_DATE('04-10-1990', 'DD-MM-YYYY'), 2002, 1003);
INSERT INTO Orders VALUES (3007, 75.75, TO_DATE('04-10-1990', 'DD-MM-YYYY'), 2004, 1002);
INSERT INTO Orders VALUES (3008, 4273.00, TO_DATE('05-10-1990', 'DD-MM-YYYY'), 2006, 1001);
INSERT INTO Orders VALUES (3010, 1309.95, TO_DATE('06-10-1990', 'DD-MM-YYYY'), 2004, 1002);
INSERT INTO Orders VALUES (3011, 9891.88, TO_DATE('06-10-1990', 'DD-MM-YYYY'), 2006, 1001);

-- 2) Display all the salesperson whose all orders worth is more than Rs. 2000.
SELECT s.Snum, s.Sname, SUM(o.Amt) FROM SalesPeople s, Orders o WHERE s.Snum = o.Snum GROUP BY s.Snum, s.Sname HAVING SUM(o.Amt) > 2000;

-- 3) Display the salesperson id handling at least two customers.
SELECT Snum FROM Customers GROUP BY Snum HAVING COUNT(*) >= 2;

-- 4) Display the salesperson names handling at least two customers.
SELECT Sname FROM SalesPeople WHERE Snum IN (SELECT Snum FROM Customers GROUP BY Snum HAVING COUNT(*) >= 2);

-- 5) Display the number of Salespeople belonging to London and Paris.
SELECT COUNT(*) FROM SalesPeople WHERE City IN ('London', 'Paris');

-- 6) Display the customer names corresponding to salesperson belonging to London and Paris.
SELECT Cname FROM Customers WHERE Snum IN (SELECT Snum FROM SalesPeople WHERE City IN ('London', 'Paris'));

-- 7) Display the customer names whose order amount is worth 1200.
SELECT DISTINCT c.Cname FROM Customers c, Orders o WHERE c.Cnum = o.Cnum AND o.Amt > 1200;

-- 8) Display the customer names who belong to the same city as their salesperson.
SELECT c.Cname, c.City FROM Customers c, SalesPeople s WHERE c.Snum = s.Snum AND c.City = s.City;

/*
9) Display the salesperson names having commission more than 10 percent and who handled
more than two customers.
*/
SELECT Sname FROM SalesPeople WHERE Comm > 0.10 AND Snum IN (SELECT Snum FROM Customers GROUP BY Snum HAVING COUNT(*) > 2);

-- 10) Display the customer's name who orders exactly one order and his salesperson name.
SELECT c.Cname, s.Sname FROM Customers c, SalesPeople s WHERE c.Snum = s.Snum AND c.Cnum IN (SELECT Cnum FROM Orders GROUP BY Cnum HAVING COUNT(*) = 1);

/*
11) Insert the details of a salesperson in the table who is a new joined and did not
handle any customer. Write a query for the salesperson who has not handle any customer.
*/
INSERT INTO SalesPeople VALUES (1008, 'Fran', 'London', 0.12);
SELECT Snum, Sname FROM SalesPeople WHERE Snum NOT IN (SELECT Snum FROM Customers);

-- 12) Write a query that counts the number of Salespeople registering orders for each day.
SELECT Odate, COUNT(DISTINCT Snum) FROM Orders GROUP BY Odate ORDER BY Odate;

/*
13) Find out the no. of Salesperson who belongs to same city and have same commission
percentage.
*/
SELECT City, Comm, COUNT(*) FROM SalesPeople GROUP BY City, Comm HAVING COUNT(*) > 1;
