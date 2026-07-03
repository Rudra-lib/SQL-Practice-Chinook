--1.List all customers’ first and last names.
SELECT
	c.FirstName ,
	c.LastName
FROM
	Customer c


--2.Show all unique countries from the Customer table.
SELECT
	DISTINCT c.Country
FROM
	Customer c


--3.Retrieve all invoices with a total greater than 10.
SELECT
	*
FROM
	Invoice i
WHERE
	i.Total > 10


--4.List customers from the USA, ordered by last name.
SELECT
	c.CustomerId ,
	c.FirstName ,
	c.LastName ,
	c.Country
FROM
	Customer c
WHERE
	c.Country = 'USA'
ORDER BY c.LastName 


--5.Show all tracks with a unit price greater than 0.99.
SELECT
	*
FROM
	Track t
WHERE
	t.UnitPrice > 0.99


--6.Display employee full names using aliases (FirstName + LastName).
SELECT
	e.EmployeeId ,
	e.FirstName AS FirstName,
	e.LastName AS LastName,
	e.FirstName || ' ' || e.LastName AS FullName
FROM
	Employee e


--7.List all cities where customers are located (no duplicates).
SELECT
	DISTINCT c.City
FROM
	Customer c


--8.Show all invoices sorted by InvoiceDate descending.
SELECT
	*
FROM
	Invoice i
ORDER BY
	i.InvoiceDate DESC


--9.Retrieve tracks with names starting with “A” (use string function).
SELECT
	t.TrackId ,
	t.Name
FROM
	Track t
WHERE
	t.Name LIKE 'A%'


--10.Show the length of each track name.
SELECT
	t.TrackId,
	t.Name,
	LENGTH(t.Name) AS TrackNameLength
FROM
	Track t


--11.Round all invoice totals to 1 decimal place.
SELECT
	i.InvoiceId,
	ROUND(i.Total, 1)
FROM
	Invoice i


--12.Replace NULL fax numbers in Customer with 'N/A'.
UPDATE
	Customer
SET
	Fax = 'N/A'
WHERE
	Fax IS NULL

SELECT c.Fax FROM Customer c --CHECKED THE COLUMN, UPDATED


--13.Convert all customer first names to uppercase.
SELECT
	UPPER(c.FirstName)
FROM
	Customer c


--14.Show the current date and time.
SELECT DATETIME()


--15.List tracks with milliseconds converted into seconds.
SELECT
	t.TrackId ,
	t.Name ,
	t.Milliseconds / 1000 AS TrackLengthInSeconds
FROM
	Track t