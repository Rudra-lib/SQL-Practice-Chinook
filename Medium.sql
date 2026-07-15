--16.List customer names along with their invoices.
SELECT
	c.CustomerId AS CustNum ,
	c.FirstName || ' ' || c.LastName AS FullName,
	i.InvoiceId AS InvoiceNum
FROM
	Customer c
INNER JOIN Invoice i ON
	c.CustomerId = i.CustomerId


--17.Show total number of invoices per customer.
SELECT
	c.CustomerId AS CustNum ,
	c.FirstName || ' ' || c.LastName AS FullName,
	COUNT(*) AS NumOfInvoices
FROM
	Customer c
INNER JOIN Invoice i ON
	c.CustomerId = i.CustomerId
GROUP BY
	c.CustomerId,
	c.FirstName,
	c.LastName

--18.Display the total sales (sum of Total) per country.
SELECT
	i.BillingCountry ,
	SUM(i.Total) AS TotalSales
FROM
	Invoice i
GROUP BY
	i.BillingCountry
ORDER BY 
	TotalSales DESC;


--19.List the top 5 most expensive tracks.
SELECT
	t.TrackId,
	t.Name ,
	t.UnitPrice
FROM
	Track t
ORDER BY
	t.UnitPrice DESC
LIMIT 5;

--20.Show average track length (milliseconds) per genre.
SELECT
	g.GenreId ,
	g.Name ,
	ROUND(AVG(t.Milliseconds), 2) AS AvgTrackLengthPerGenre
FROM
	Track t
INNER JOIN Genre g ON
	t.GenreId = g.GenreId
GROUP BY
	g.GenreId ,
	g.Name


--21.Retrieve albums with their artist names.
SELECT
	a.AlbumId AS AlbumNum,
	a.Title AS AlbumName ,
	a2.Name as ArtistName
FROM
	Album a
INNER JOIN Artist a2 ON
	a.ArtistId = a2.ArtistId


--22.Count how many tracks exist in each album.
SELECT
	a.AlbumId AS AlbumNum,
	a.Title AS AlbumName,
	COUNT(t.TrackId) AS NumOfTraksPerAlbum
FROM
	Track t
INNER JOIN Album a ON
	t.AlbumId = a.AlbumId
GROUP BY
	a.AlbumId,
	a.Title


--23.Show customers who have spent more than $50.
SELECT
	c.CustomerId AS CustNum ,
	c.FirstName || ' ' || c.LastName AS FullName,
	SUM(i.Total) AS TotalSpent
FROM
	Customer c
INNER JOIN Invoice i ON
	c.CustomerId = i.CustomerId
GROUP BY
	c.CustomerId,
	c.FirstName,
	c.LastName
HAVING SUM(i.Total) > 50


--24.List invoices with customer full name and invoice total.
SELECT
	i.InvoiceId AS InvoiceNum,
	c.FirstName || ' ' || c.LastName AS FullName,
	i.Total AS InvoiceTotal
FROM
	Invoice i
INNER JOIN Customer c ON
	i.CustomerId = c.CustomerId
ORDER BY 
	i.InvoiceId;


--25.Find the longest track in the database.
SELECT
	t.TrackId ,
	t.Name ,
	t.Milliseconds
FROM
	Track t
ORDER BY
	t.Milliseconds DESC
LIMIT 1

SELECT --PREVENTS TIES AND RUNS ON EVERY ENGINE
    TrackId,
    Name,
    Milliseconds
FROM Track
WHERE Milliseconds = (
    SELECT MAX(Milliseconds)
    FROM Track
);


--26.Display employees and the customers they support.
SELECT
	e.EmployeeId ,
	e.FirstName || ' ' || e.LastName AS EmployeeFullName,
	c.CustomerId ,
	c.FirstName || ' ' || c.LastName AS CustomerFullName
FROM
	Employee e
LEFT JOIN Customer c ON
	e.EmployeeId = c.SupportRepId


--27.Show the number of customers supported by each employee.
