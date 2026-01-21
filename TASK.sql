/*CREATE TABLE pack_grades(
	grade_id INT PRIMARY KEY,
	grade_name VARCHAR(100),
	min_price FLOAT,
	max_price FLOAT
);

CREATE TABLE sectors(
	sector_id INT PRIMARY KEY,
	sector_name VARCHAR(100)
);

CREATE TABLE packages(
	pack_id INT PRIMARY KEY,
	speed FLOAT,
	strt_date DATE,
	monthly_payment FLOAT,
	sector_id INT,

	FOREIGN KEY (sector_id) REFERENCES sectors(sector_id)
);

CREATE TABLE customers(
	cust_id INT PRIMARY KEY,
	first_name VARCHAR(100),
	last_name VARCHAR(100),
	birth_date DATE,
	join_date DATE,
	city VARCHAR(100),
	state_name VARCHAR(100),
	street VARCHAR(100),
	main_phone_num VARCHAR(100),
	secondory_phone_num VARCHAR(100),
	fax VARCHAR(100),
	monthly_discount FLOAT,
	pack_id INT,

	FOREIGN KEY (pack_id) REFERENCES packages(pack_id)
);*/

--INSERT DATA
INSERT INTO pack_grades (grade_id, grade_name, min_price, max_price)
VALUES
(1, 'Basic', 199.00, 399.00),
(2, 'Standard', 400.00, 799.00),
(3, 'Premium', 800.00, 1499.00);


INSERT INTO sectors (sector_id, sector_name)
VALUES
(1, 'Residential'),
(2, 'Commercial'),
(3, 'Corporate');


INSERT INTO packages (pack_id, speed, strt_date, monthly_payment, sector_id)
VALUES
(101, 50.5, '2024-01-01', 299.00, 1),
(102, 100.0, '2024-02-01', 599.00, 1),
(103, 200.0, '2024-03-01', 999.00, 2),
(104, 500.0, '2024-04-01', 1499.00, 3);


INSERT INTO customers (
    cust_id, first_name, last_name, birth_date, join_date,
    city, state_name, street,
    main_phone_num, secondory_phone_num, fax,
    monthly_discount, pack_id
)
VALUES
(1, 'Rahul', 'Sharma', '1995-06-15', '2024-01-10',
 'Ahmedabad', 'Gujarat', 'CG Road',
 '9876543210', '9123456789', '079-123456',
 50.00, 101),

(2, 'Priya', 'Patel', '1998-09-20', '2024-02-05',
 'Surat', 'Gujarat', 'Ring Road',
 '9988776655', NULL, NULL,
 75.00, 102),

(3, 'Amit', 'Verma', '1990-03-12', '2024-03-18',
 'Mumbai', 'Maharashtra', 'Andheri East',
 '9090909090', '8080808080', '022-445566',
 100.00, 103);

INSERT INTO customers (
	cust_id, first_name, last_name, birth_date, join_date,
    city, state_name, street,
    main_phone_num, secondory_phone_num, fax,
    monthly_discount, pack_id
)
 VALUES
(4, 'Naman', 'Sharma', '1980-03-12', '2025-03-18',
 'Mumbai', 'Maharashtra', 'Andheri East',
 '9090909090', '8080808080', '022-445566',
 100.00, 103);

 INSERT INTO customers (
	cust_id, first_name, last_name, birth_date, join_date,
    city, state_name, street,
    main_phone_num, secondory_phone_num, fax,
    monthly_discount, pack_id
)
 VALUES
(5, 'Aman', 'Agarval', '1980-03-12', '2025-03-18',
 'Mumbai', 'Maharashtra', 'Andheri East',
 '9090909090', '8080808080', '022-445566',
 100.00, 103);

SELECT * FROM pack_grades;
SELECT * FROM packages;
SELECT * FROM sectors;
SELECT * FROM customers;

--Queries:
--1 Customers and internet packages (Customers & Packages tables) –

	--a Write a query to display first name, last name, package number and internet speed for all customers. 
	SELECT c1.first_name, c1.last_name, c1.pack_id, p1.speed
	FROM customers c1
	INNER JOIN Packages p1 ON c1.pack_id = p1.pack_id;

	--b Write a query to display first name, last name, package number and internet speed for all customers whose package number equals 22 or 27. Order the query in ascending order by last name. 
	SELECT c1.first_name, c1.last_name, c1.pack_id, p1.speed
	FROM customers c1
	INNER JOIN Packages p1 ON c1.pack_id = p1.pack_id
	WHERE c1.pack_id IN (101,102)
	ORDER BY c1.last_name ASC;


--2 Internet packages and sectors – 

	--a Display the package number, internet speed, monthly payment and sector name for all packages (Packages and Sectors tables). 
	SELECT p1.pack_id, p1.speed, p1.monthly_payment, s1.sector_name, s1.sector_id
	FROM packages p1
	INNER JOIN sectors s1 ON p1.sector_id = s1.sector_id;

	
	--b Display the customer name, package number, internet speed, monthly payment and sector name for all customers (Customers, Packages and Sectors tables). 
	SELECT c.first_name, c.pack_id, p.speed, p.monthly_payment, s.sector_name
	FROM customers c
	INNER JOIN packages p ON c.pack_id = p.pack_id
	INNER JOIN sectors s ON p.sector_id = s.sector_id;


	--c Display the customer name, package number, internet speed, monthly payment and sector name for all customers in the business sector (Customers, Packages and Sectorstables). 
	SELECT c.first_name, c.pack_id, p.speed, p.monthly_payment, s.sector_name
	FROM customers c
	INNER JOIN packages p ON c.pack_id = p.pack_id
	INNER JOIN sectors s ON p.sector_id = s.sector_id
	WHERE s.sector_name IN('Residential');



--3 Display the last name, first name, join date, package number, internet speed and sector name for all customers in the private sector who joined the company in the year 2006. 
	SELECT
		C.last_name,
		C.first_name,
		C.join_date,
		P.pack_id AS PackageNumber,
		P.speed AS InternetSpeed,
		S.sector_name
	FROM
		customers C
	INNER JOIN
		packages P ON C.Pack_id = P.Pack_id
	INNER JOIN
		sectors S ON P.Sector_id = S.Sector_id
	WHERE
		S.sector_name = 'Residential' 
		AND YEAR(C.join_date) = 2024;


	
--4 Display the package number, internet speed, monthly payment and package grade for all packages (Packages and Pack_Grades tables).
	SELECT p.pack_id, p.speed, p.monthly_payment, p1.grade_id, p1.grade_name
	FROM packages p
	JOIN pack_grades p1 ON p.monthly_payment BETWEEN p1.min_price AND p1.max_price;


--5 Customers and internet packages (Customers and Packages tables) 

	--a Display the first name, last name, internet speed and monthly payment for all customers. Use INNER JOIN to solve this exercise. 
	SELECT c.first_name, c.last_name, p.speed, p.monthly_payment
	FROM customers c
	INNER JOIN packages p ON c.pack_id = p.pack_id;


	--b Modify last query to display all customers, including those without any internet package. 
	SELECT c.first_name, c.last_name, p.speed, p.monthly_payment
	FROM customers c
	LEFT JOIN packages p ON c.pack_id = p.pack_id;


	--c Modify last query to display all packages, including those without any customers. 
	SELECT 
		c.first_name,
		c.last_name,
		p.speed,
		p.monthly_payment,
		p.pack_id
	FROM customers c
	RIGHT JOIN packages p
		ON c.pack_id = p.pack_id;

	
	--d Modify last query to display all packages and all customers. 
	SELECT 
		c.first_name,
		c.last_name,
		p.speed,
		p.monthly_payment
	FROM customers c
	FULL OUTER JOIN packages p
		ON c.pack_id = p.pack_id;


--6 Display the last name, first name and package number for all customers who have the same package number as customer named ‘Amado Taylor’ (Customers table). 
	SELECT last_name, first_name, pack_id
	FROM customers
	WHERE pack_id IN (
			SELECT pack_id
			FROM customers
			WHERE first_name = 'Amit' AND last_name = 'Verma');

--7 Display the last name, first name and monthly discount for all customers whose monthly discount is lower than the monthly discount of employee number 103 (Customers table). 
	SELECT last_name, first_name, monthly_discount 
	FROM customers 
	WHERE monthly_discount < (
		SELECT monthly_discount 
		FROM customers 
		WHERE cust_id = 3
	);

--8 Display the package number and internet speed for all packages whose internet speed is equal to the internet speed of package number 10 (Packages table). 
	SELECT pack_id, speed 
	FROM packages
	WHERE speed = (
		SELECT speed 
		FROM packages
		WHERE pack_id = 101
	);

--Part 1 – Basic Usage 

--1 Display the lowest last name alphabetically (Customers table). 
	SELECT MIN(last_name) AS LowestLastName
	FROM customers;

--2 Display the average monthly payment (Packages table). 
	SELECT AVG(monthly_payment) AS MothlyPayments
	FROM packages;

--3 Display the highest last name alphabetically (Customers table). 
	SELECT MAX(last_name) AS LowestLastName
	FROM customers;

--4 Display  the number of internet packages (Packages table). 
	SELECT Speed, COUNT(*) AS NumberOfPackages
	FROM Packages
	GROUP BY Speed;

--5 Display the number of records in  Customers table. 
	SELECT cust_id, COUNT(*) AS NumberOfRecords
	FROM customers
	GROUP BY cust_id;

--6 Display the number of distinct states  (Customers table). 
	SELECT COUNT(DISTINCT state_name) AS NumberOfStates
	FROM customers;

--7 Display the number of distinct internet speeds (Packages table). 
	SELECT COUNT(DISTINCT speed) AS NumberOfInternetSpeed
	FROM packages;

--8 Display the number of values (exclude Nulls) in Fax column (Customers table). 
	SELECT fax FROM customers;

--9 Display the number of Null values in Fax column (Customers table). 
	SELECT fax FROM customers
	WHERE fax is NULL;

--10 Display the highest, lowest and average monthly discount (Customers table). 
	SELECT max(monthly_discount) AS HighestDiscount
	FROM customers;

	SELECT min(monthly_discount) AS LowestDiscount
	FROM customers;

	SELECT avg(monthly_discount) AS AverageDiscount
	FROM customers;

--Part 2 – GROUP BY and HAVING clauses 

--1 Display the state and the number of customers for each state (Customers table). 
	SELECT state_name, COUNT(cust_id) AS CountState
	FROM customers
	GROUP BY state_name;

--2 Display the internet speed and the average monthly payment for each speed (Packages table). 
	SELECT speed, AVG(monthly_payment) AS TotalPayment
	FROM packages
	GROUP BY speed;

--3 Display the state and the number of distinct cities for each state (Customers table). 
	SELECT state_name, COUNT(DISTINCT city) AS CountCity
	FROM customers
	GROUP BY state_name;

--4 Display the sector number and the highest monthly payment for each sector (Packagestable). 
	SELECT sector_id, MAX (monthly_payment) AS HighestPayment
	FROM packages
	GROUP BY sector_id;

--5 Package number and average monthly discount (Customers table) – 

	--a Display the package number and the average monthly discount for each package. 
		SELECT pack_id, AVG(monthly_discount) AS monthlyDiscount
		FROM customers
		GROUP BY pack_id;

	--b Display the package number and the average monthly discount for each package, only for packages whose number equals 22 or 13. 
		SELECT pack_id, AVG(monthly_discount) AS monthlyDiscount 
		FROM customers 
		WHERE pack_id IN (102, 101)
		GROUP BY pack_id;

--6 Display the highest, lowest and average monthly payment for each internet speed (Packages table). 
	SELECT speed, 
		MAX(monthly_payment) AS HighestPayment, 
		MIN(monthly_payment) AS LowestPayment, 
		AVG(monthly_payment) AS AveragePayment
	FROM 
		Packages
	GROUP BY 
		speed;

--7 The number of customer in each internet package (Customers table) – 

	--a Display the package number and the number of customers for each package number. 
		SELECT pack_id, COUNT(cust_id) AS NumberOfCustomers
		FROM customers
		GROUP BY pack_id;

	--b Modify the query to display the package number and number of customers for each package number, only for the customers whose monthly discount is greater than 20. 
		SELECT pack_id, COUNT(cust_id) AS NumberOfCustomers
		FROM customers
		WHERE monthly_discount > 75
		GROUP BY pack_id;

	--c Modify the query to display the package number and number of customers for each package number, only for the packages with more than 100 customers. 
		SELECT pack_id, COUNT(*) AS num_customers
		FROM customers
		GROUP BY pack_id
		HAVING COUNT(*) > 100;

--8 Display the state, city and number of customers for each state and city. 
	SELECT state_name, city, COUNT(cust_id) AS NumberOfCustomers
	FROM customers
	GROUP BY state_name, city;
	
--9 Cities and the average monthly discount (Customers table) – 
	--a Display the city and the average monthly discount for each city 
		SELECT city, COUNT(monthly_discount) AS MonthlyDiscount
		FROM customers
		GROUP BY city;
		
	--b Display the city and the average monthly discount for each city, only for the customers whose monthly discount is greater than 20 
		SELECT city, AVG(monthly_discount) AS MonthlyDiscount
		FROM customers
		WHERE monthly_discount > 20
		GROUP BY city;

--10 States and the lowest monthly discount (Customers table) – 

	--a Display the state and the lowest monthly discount for each state. 
		SELECT state_name, MIN(monthly_discount) AS lowestDiscount 
		FROM customers
		GROUP BY state_name;

	--b Display the state and lowest monthly discount for each state, only for states where the lowest monthly discount is greater than 10 
		SELECT state_name, MIN(monthly_discount) AS lowestDiscount
		FROM customers
		WHERE monthly_discount > 10
		GROUP BY state_name;

--11 Display the internet speed and number of package for each internet speed, only for the internet speeds with more than 8 packages. 
	SELECT speed, COUNT(pack_id) AS numberOfPackage
	FROM packages
	WHERE speed > 8
	GROUP BY speed;

--Exercise
--1 Display the first name, last name, city and state for all customers who live in the same state as customer number 170 (Customers table). 
	SELECT first_name, last_name, city, state_name 
	FROM customers
	WHERE state_name = (
		SELECT state_name 
		FROM customers 
		WHERE cust_id = 2
	);

	
--2 Display the package number, internet speed and sector number for all packages whose sector number equals to the sector number of package number 10 (Packagestable). 
	SELECT pack_id, speed, sector_id
	FROM packages
	WHERE sector_id = (
		SELECT sector_id 
		FROM packages
		WHERE pack_id = 103
	);

--3 Display the first name, last name and join date for all customers who joined the company after customer number 540 (Customers table). 
	SELECT first_name, last_name, join_date
	FROM customers
	WHERE join_date > (
		SELECT join_date
		FROM customers
		WHERE cust_id = 3
	);

--4 Display the first name, last name and join date for all customers who joined the company on the same month and on the same year as customer number 372 (Customers table). 
	SELECT first_name, last_name, join_date
	FROM customers
	WHERE MONTH(join_date) = (SELECT MONTH(join_date) FROM customers WHERE cust_id = 4)
	  AND YEAR(join_date) = (SELECT YEAR(join_date) FROM customers WHERE cust_id = 4);

--5 Display the first name, last name, city, state and package number for all customers whose internet speed is “5Mbps” (Customers and Packages table). 
	SELECT c.first_name, c.last_name, c.city, c.state_name, c.pack_id 
	FROM customers c
	INNER JOIN packages p ON c.pack_id = p.pack_id
	WHERE p.speed = 50.5;

--6 Display the package number, internet speed and strt_date (the date it became available) for all packages who became available on the same year as package number 7 (Packages table). 
	SELECT pack_id, speed, strt_date
	FROM packages
	WHERE YEAR(strt_date) = (SELECT YEAR(strt_date) FROM packages WHERE pack_id=104);

--7 Display the first name, monthly discount, package number, main phone number and secondary phone number for all customers whose sector name is Business (Customers, Packages and Sectors tables). 
	SELECT c.first_name, c.monthly_discount, c.pack_id, c.main_phone_num, c.secondory_phone_num
	FROM customers c
	INNER JOIN packages p ON c.pack_id = p.pack_id
	INNER JOIN sectors s ON p.sector_id = s.sector_id
	WHERE s.sector_name = 'Commercial';

--8 Display the first name, monthly discount and package number for all customers whose monthly payment is greater than the average monthly payment (Customers and Packages table). 
	SELECT c.first_name, c.monthly_discount, c.pack_id
	FROM customers c
	INNER JOIN packages p ON c.pack_id = p.pack_id
	WHERE monthly_payment > (
		SELECT AVG(monthly_payment)
		FROM packages
	);

--9 Display the first name, city, state, birthdate and monthly discount for all customers who was born on the same date as customer number 179, and whose monthly discount is greater than the monthly discount of customer number 107 (Customerstable) 
	SELECT first_name, city, state_name, birth_date, monthly_discount
	FROM customers
	WHERE birth_date = (
		SELECT birth_date
		FROM customers
		WHERE cust_id = 4
	)
	AND monthly_discount >= (
		SELECT monthly_discount 
		FROM customers 
		WHERE cust_id = 4
	);

--10 Display all the data from Packages table for packages whose internet speed equals to the internet speed of package number 30, and whose monthly payment is greater than the monthly payment of package number 7 (Packages table). 
	SELECT * FROM packages
	WHERE speed =(
		SELECT speed
		FROM packages 
		WHERE pack_id = 102
	)
	AND monthly_payment > (
		SELECT monthly_payment
		FROM packages 
		WHERE pack_id = 101
	);


--11 Display the package number, internet speed, and monthly payment for all packages whose monthly payment is greater than the maximum monthly payment of packages with internet speed equals to “5Mbps” (Packages table). 
	SELECT pack_id, speed, monthly_payment 
	FROM packages
	WHERE monthly_payment > (
		SELECT MAX(monthly_payment) 
		FROM packages
		WHERE speed = 50.5
	);

--12 Display  the package number, internet speed and monthly payment for all packages whose monthly payment is greater than the minimum monthly payment of packages with internet speed equals to “5Mbps” (Packages table). 
	SELECT pack_id, speed, monthly_payment 
	FROM packages
	WHERE monthly_payment > (
		SELECT MIN(monthly_payment) 
		FROM packages
		WHERE speed = 50.5
	);

--13 Display the package number, internet speed and monthly payment for all packages whose monthly payment is lower than the minimum monthly payment of packages with internet speed equals to “5Mbps” (Packages table).
	SELECT pack_id, speed, monthly_payment 
	FROM packages
	WHERE monthly_payment < (
		SELECT MIN(monthly_payment) 
		FROM packages
		WHERE speed = 50.5
	);

--14 Display the first name, monthly discount and package number for all customers whose monthly discount is lower than the average monthly discount, and whose package number is the same as customer named “Kevin” 
SELECT first_name, monthly_discount, pack_id
FROM customers
WHERE monthly_discount < (
	SELECT AVG(monthly_discount )
	FROM customers
)
AND pack_id IN (
	SELECT pack_id
	FROM Customers
	WHERE first_name = 'Priya'
);

