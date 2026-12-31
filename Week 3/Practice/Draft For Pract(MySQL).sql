--COULD IT NOT HAVE BEEN CONCATENATED?

select
      concat(c.first_name, ' ', c.last_name) as "Full Name",
      sum(p.amount) as "Total Amount Paid"
from
    Customers as c
join
    Payments as p
on
  c.customer_id = p.customer_id
group by
      c.first_name
order by
      c.last_name desc;
      
      --seems to not work, so figure out why, FIXED
      
-- Write a query to display for each store its store ID, city, and country.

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
--CORRECT

select
      cus.first_name,
      count(actor_id) --gorup by and having instead of where
from
    customer cus
join
    actor act
    on
    cus.first_name = act.first_name
join
    film_actor as flmact
    on
    flmact.actor_id = act.actor_id
group by
      cus.first_name
having
      cus.first_name = flmact.first_name;