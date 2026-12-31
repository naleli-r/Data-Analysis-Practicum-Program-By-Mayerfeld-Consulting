--sat session
--2
select
	name
from
	category;

--3
select
	name
from
	language;

--4
select 
	customer_id,
	amount,
	payment_date
from
	payment
	
--5
select
	first_name,
	last_name
from
	actor
order by 
	last_name desc,
	first_name desc
limit 1;

--6
select 
	city
from 
	city
order by
	city asc
limit 1;

--7
select
	min(postal_code) as smallest_postal_code
from 
	address;

--8
select
	amount
from 	
	payment
where
	amount >= 4.99;

--9
select
	first_name,
	last_name
from
	staff
where
	store_id = 1;
	
--10
select
	title
from
	film
where 
	language_id != 1; 

--11
SELECT
    CONCAT(
        last_name,
        ' ',
        LEFT(first_name, 1),
        '.'
    ) AS "Actor initial"
FROM
    actor;

--12
--easier
select
	concat(first_name, ' ', left(last_name, 1), '.', '*') as Customer_name
from
	customer;

--harder
select	
	concat(first_name, ' ', left(last_name, 1),
	REGEXP_REPLACE(substring(last_name from 2), '.', '*', 'g')) as "Customer_name"
from
	customer
where
	active = 1;

select 		
	last_name
from
	customer;

select
	concat(first_name, ' ', left(last_name, 1), repeat('*', length(last_name)-1)) as customer_name --why the -1, checked out but why
from
	customer;