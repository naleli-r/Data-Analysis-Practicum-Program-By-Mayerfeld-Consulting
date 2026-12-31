--3
select
	title,
	film_year,
	revenue_mils
from
	movies -- has genre unlike film
where
	revenue_mils is not null 
	and genre = 'Comedy';

--4
/*Display how many films there are in the database for each year. 
 *Output should only contain the year and number of films with 
 *oldest films appearing first.*/

--is this film or movies? 
select 
	title,
	release_year
from
	film; -- one year, 2006
select
	title,
	film_year
from
	movies; -- multiple years

select
	release_year as "Release Year", --non-agg and agg, group by
	count(film_id) as "No. of Films" --film_id bcoz it's unique for each
from
	film
group by
	release_year
order by
	release_year asc;

select
	film_year as "Film Year", --non-agg and agg, group by
	count(film_rank) as "No. of Films" --film_rank because it's unique
from
	movies
group by
	film_year
order by
	film_year asc;

-- 6
/*Display the highest revenue amount for each year – output should 
  show the film_year and revenue_mils and it should show oldest 
  films first.*/
--movies, max
select
	film_year as "Film Year", --non-agg
	max(revenue_mils) as "Revenue (Mils)" --agg
from
	movies
group by
	film_year
order by 
	film_year asc;

--7
/*List highest postal codes for all districts staring with either
  A, B, C, or D ordered by the starting letter*/
select
	postal_code,
	district
from
	address;

select 
	left(district, 1) as "Letter",
	max(postal_code) as "Highest Postal Code"
from
	address
where
	postal_code is not null --get rid of districts with no postal code
	and left(district, 1) in ('A', 'B', 'C', 'D')
group by
	"Letter"
order by
	"Letter" asc;
--same
select 
	left(district, 1) as "Letter",
	max(postal_code) as "Highest Postal Code"
from
	address
where
	left(district, 1) in ('A', 'B', 'C', 'D')
group by
	"Letter"
order by
	"Letter" asc;

--8
/*Show the ID and average money spent, rounded to 
  3 decimal points, from 15 top spending customers 
  (by average spent) that spent below 4.5 so that customers 
  who spent more appear at the top.*/
select 
	*
from
	payment;

select
	customer_id as "Customer ID",
	round(avg(amount), 3) as "Average Spent"
from
	payment
group by
	customer_id
having
	round(avg(amount), 3) < 4.5
order by
	"Average Spent" desc
limit 15;

--9
/*Show the total number of actors who share their 
 last name with 3 or more other actors.*/
select
	*
from
	actor;

select -- can't nest aggregate functions, have to use subqueries
	sum(count(actor_id)) as "No. of Actors" --actor_id used because it's unique
from
	actor
group by
	last_name
having
	count(last_name) > 3;

select -- can't nest aggregate functions, have to use subqueries
	count(actor_id) as no_of_actors --actor_id used because it's unique
from
	actor
group by
	last_name
having
	count(last_name) > 3;

select
	count(actor_id) as "Total Number" --actor_id used because it's unique
from
	actor
where
	last_name in ( --agg. functions cannot be nested, use subqueries
	select
		last_name
	from
		actor
	group by
		last_name
	having
		count(last_name) > 3);

--MIIIIINES
select 
	sum(no_of_actors) as "Total No. of Actors" 
from (					--agg. functions cannot be nested, make subquery
	select 
		count(actor_id) as no_of_actors   --actor_id because it's unique
	from
		actor
	group by 
		last_name
	having 
		count(last_name) > 3) as "No. of Last Names"; --subquery must have alias

--10
/*Show the total revenue by month.
  Hint: Research “EXTRACT”.*/
select 
	*
from
	film; --date
select
	*
from
	movies; --revenue...can't extract month
select 
	*
from
	payment; --payment and date

select 
	extract(month from last_update)
from
	film;

select  --film does not have revenue/amount, movies does not have dates, payment has both
	extract(month from payment_date) as "Month",
	sum(amount) as "Total Revenue"
from
	payment
group by
	"Month"
order by
	"Month" asc;

select 
	title
from
	movies
order by
	title asc;
select
	title
from 
	film
order by
	title asc;

select
	*
from 
	inventory
order by
	film_id asc;
select
	*
from 
	film
order by
	film_id asc;

select
	count(distinct film_id)
from 
	film;
select
	count(distinct film_id)
from 
	inventory;

select 
	*
from 
	movies;
select
	*	
--concat(first_name, ' ', last_name) as "full name"
from
	actor;

select
	*
from
	film_actor;
select
	*
from
	actor
order by 
	actor_id asc;
