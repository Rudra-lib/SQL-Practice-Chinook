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
SELECT
	e.EmployeeId ,
	e.FirstName || ' ' || e.LastName AS EmployeeFullName,
	COUNT(c.CustomerId) AS NumOfCustPerEmployee
FROM
	Employee e
LEFT JOIN Customer c ON
	e.EmployeeId = c.SupportRepId
GROUP BY
	e.EmployeeId,
	e.FirstName,
	e.LastName


--28.List all tracks that belong to the “Rock” genre.
SELECT
	t.TrackId,
	t.Name AS TrackName,
	g.GenreId ,
	g.Name AS GenreName
FROM
	Track t
INNER JOIN Genre g ON
	t.GenreId = g.GenreId
WHERE
	g.Name = 'Rock'


--29.Find all invoices that have more than 3 line items.
SELECT
	i.InvoiceId ,
	COUNT(il.InvoiceLineId) AS NumOfInvoiceLines
FROM
	Invoice i
INNER JOIN InvoiceLine il ON
	i.InvoiceId = il.InvoiceId
GROUP BY
	i.InvoiceId
HAVING COUNT(il.InvoiceLineId) > 3


--30.Show total quantity sold per track.
SELECT
	t.TrackId ,
	t.Name AS TrackName,
	IFNULL(SUM(il.Quantity), 0) AS TotalTrackQuantity
FROM
	Track t
LEFT JOIN InvoiceLine il ON
	t.TrackId = il.TrackId
GROUP BY
	t.TrackId ,
	t.Name
--Gemini added left and ifnull -- which is important.


--31.Display playlist names and number of tracks in each playlist.
SELECT
	p.PlaylistId,
	p.Name AS PlaylistName,
	COUNT(pt.TrackId) AS NumOfTracks
FROM
	Playlist p
LEFT JOIN PlaylistTrack pt ON
	p.PlaylistId = pt.PlaylistId
GROUP BY
	p.PlaylistId,
	p.Name
ORDER BY
	NumOfTracks DESC
--Both added left -- which is important.


--32.Show the most recent invoice date.
SELECT
	i.InvoiceDate
FROM
	Invoice i
ORDER BY
	i.InvoiceDate DESC
LIMIT 1


SELECT
	MAX(i.InvoiceDate) AS RecentInvoiceDate
FROM
	Invoice i


--33.Find customers who have never made a purchase (subquery).
SELECT
	c.CustomerId ,
	c.FirstName || ' ' || c.LastName AS FullName
FROM
	Customer c
WHERE
	c.CustomerId NOT IN (
	SELECT
		DISTINCT i.CustomerId
	FROM
		Invoice i
		)


SELECT 
	c.CustomerId ,
	c.FirstName || ' ' || c.LastName AS FullName
FROM
	Customer c
LEFT JOIN Invoice i ON
	c.CustomerId = i.CustomerId
WHERE i.InvoiceId IS NULL


--Both suggested this
SELECT
    c.CustomerId,
    c.FirstName || ' ' || c.LastName AS FullName
FROM Customer c
WHERE NOT EXISTS (
    SELECT 1
    FROM Invoice i
    WHERE i.CustomerId = c.CustomerId
);


--34.Show all tracks priced above the average track price.
SELECT
	t.TrackId ,
	t.Name AS TrackName ,
	t.UnitPrice
FROM
	Track t
WHERE
	t.UnitPrice > (
	SELECT
		AVG(t2.UnitPrice)
	FROM
		Track t2 )


--35.List customers whose email contains “gmail”.
SELECT
	c.CustomerId ,
	c.FirstName || ' ' || c.LastName AS FullName,
	c.Email
FROM
	Customer c
WHERE c.Email LIKE '%gmail%'


--36.Show invoices between two specific dates.
SELECT
	i.InvoiceDate
FROM
	Invoice i
WHERE
	i.InvoiceDate > '2009-01-01'
	AND i.InvoiceDate < '2009-01-31'
	

SELECT
	i.InvoiceDate
FROM
	Invoice i
WHERE
	i.InvoiceDate BETWEEN '2009-01-01' AND '2009-01-31'


--37.Display top 3 countries by total sales.
SELECT
	i.BillingCountry ,
	SUM(i.Total) AS TotalSales
FROM
	Invoice i
GROUP BY
	i.BillingCountry
ORDER BY TotalSales DESC
LIMIT 3


--38.Show total sales per year.
SELECT
	STRFTIME('%Y', i.InvoiceDate ) AS SaleYear,
	SUM(i.Total) AS Sales
FROM
	Invoice i
GROUP BY
	STRFTIME('%Y', i.InvoiceDate )


--39.List tracks and categorize them as “Long” or “Short” (CASE).
SELECT
	t.TrackId,
	t.Name as TrackName,
	t.Milliseconds As TrackLength,
	(CASE
		when t.Milliseconds > 500000 then 'Long'
		when t.Milliseconds > 200000 AND t.Milliseconds < 500000 then 'Medium'		
		else 'Short'
	END) as Category
from
	Track t
	
--both suggested the below case statement condition
SELECT
	t.TrackId,
	t.Name AS TrackName,
	t.Milliseconds AS TrackLength,
	CASE
		WHEN t.Milliseconds >= 500000 THEN 'Long'
		WHEN t.Milliseconds >= 200000 THEN 'Medium'		
		ELSE 'Short'
	END AS Category
FROM
	Track t;


--40.Show albums that have more than 10 tracks.
SELECT
	a.AlbumId ,
	a.Title AS AlbumName,
	COUNT(t.TrackId) AS NumOfTracks
FROM
	Track t
INNER JOIN Album a ON
	t.AlbumId = a.AlbumId
GROUP BY
	a.AlbumId ,
	a.Title
HAVING
	NumOfTracks > 10
ORDER BY
	NumOfTracks DESC