--1
SELECT 
	last_name AS "Last Name",
	COUNT(actor_id) AS "No. of People"
FROM
	actor
GROUP BY 
	last_name
ORDER BY 
	last_name ASC;

--2
SELECT
	last_name AS "Last Name",
	COUNT(actor_id) AS "No. of People"
FROM 
	actor
GROUP BY 
	last_name
HAVING 
	COUNT(last_name) >= 3
ORDER BY
	"No. of People" DESC;

--3
SELECT
	title AS "Movie Title",
	film_year AS "Film Year",
	revenue_mils AS "Revenue (Mils)"
FROM
	movies
WHERE
	revenue_mils IS NOT NULL 
	AND genre = 'Comedy' 
ORDER BY
	revenue_mils DESC;

--4
SELECT
	film_year AS "Film Year", --non-agg and agg, group by
	COUNT(film_rank) AS "No. of Films" --film_rank because it's unique
FROM
	movies
GROUP BY
	film_year
ORDER BY
	film_year ASC;

--5
SELECT
	director AS "Director",
	COUNT(film_rank) AS "No. of Films"--film_rank is unique
FROM
	movies --only table with director
GROUP BY
	director
HAVING
	COUNT(film_rank) > 4
ORDER BY
	COUNT(film_rank) DESC,
	director ASC; --alphabetic sorting for ties

--6
SELECT
	film_year AS "Film Year", --non-agg
	MAX(revenue_mils) AS "Revenue (Mils)" --agg, group by
FROM
	movies
GROUP BY
	film_year
ORDER BY 
	film_year ASC;

--7
SELECT 
	LEFT(district, 1) AS "Letter", --starting letters of districts
	MAX(postal_code) AS "Highest Postal Code"
FROM
	address
WHERE
	postal_code IS NOT NULL --be thorough and get rid of districts with no postal code
	AND LEFT(district, 1) IN ('A', 'B', 'C', 'D')
GROUP BY
	"Letter"
ORDER BY
	"Letter" ASC;

--8
SELECT
	customer_id AS "Customer ID",
	ROUND(AVG(amount), 3) AS "Average Spent"
FROM
	payment
GROUP BY
	customer_id
HAVING
	ROUND(AVG(amount), 3) < 4.5
ORDER BY
	"Average Spent" DESC
LIMIT 15; --provides 15 values (top 15)

--9
SELECT 
	SUM(no_of_actors) AS "Total No. of Actors" 
FROM (					--agg. functions cannot be nested, make subquery
	SELECT 
		COUNT(actor_id) AS no_of_actors   --actor_id because it's unique
	FROM
		actor
	GROUP BY 
		last_name
	HAVING 
		COUNT(last_name) > 3) AS "No. of Last Names"; --subquery must have alias

--10
SELECT  --film does not have revenue/amount, movies does not have dates, payment has both
	EXTRACT(MONTH FROM payment_date) AS "Month",
	SUM(amount) AS "Total Revenue"
FROM
	payment
GROUP BY
	"Month"
ORDER BY
	"Month" ASC;