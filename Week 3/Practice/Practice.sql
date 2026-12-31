/*Learning from part 2 of the fundamental and 
praciticing on my own before using Renato's code*/

-- Task 3 
-- Write a query to display for each store its store ID, city, and country.
/*CORRECT*/

select
	* --need store_id, address_id
from
	store;
select
	*--address_id gives city_id
from
	address;
select
	*--city, city_id gives us country_id
from
	city;
select
	* --country_id and country
from
	country; 

select
      st.store_id,
      cty.city,
      cntry.country
from
    store as st
join
    address as a
    on
    st.address_id = a.address_id
join
    city as cty
    on
    cty.city_id = a.city_id
join
    country as cntry
    on
    cntry.country_id = cty.country_id
group by
      st.store_id,
      cty.city,
      cntry.country;
    
/*CORRECT, and 
 here's Renatos:*/
SELECT
    st.store_id,
    ct.city,
    cn.country
FROM
    store AS st
INNER JOIN
    address AS ad
ON
    st.address_id = ad.address_id
INNER JOIN
    city AS ct 
ON
    ad.city_id  = ct.city_id
INNER JOIN
    country AS cn
ON
    ct.country_id = cn.country_id;


/*Task 1 --
The marketing team are having a really tough day in the office,
and are running out of ideas.
Their best idea, is to let people know how many films have actors in that
share the same first name as the customer? 
For example. If a customer is called Alex, we want to let them know how many
films have an actor called Alex in!
ka left JOIN*/

select * from customer; --first_name
select * from actor; --first_name and actor_id..check for equality with customer's and use actor_id ... count(actor_id)
select * from film_actor; ---actor_id
--count of actor_ids (film_actor) per film_id (film_actor) that have first_name (actor) matching customers's
