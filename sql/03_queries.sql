select count(o.courier) as count_orders, c.has_car
from orders o
join couriers c on o.courier = c.id
group by c.has_car
order by count(o.*) desc
limit 5;


select r.name, avg(orev.rating) as rating
from restaurants r 
join restaurant_cuisines rc on r.id = rc.restaurant 
join cuisine_types ct on rc.cuisine = ct.id
join orders o on r.id = o.restaurant 
join order_review orev on o.id = orev.order_id 
where ct.name = 'italian'
group by r.name
order by rating desc;


select avg(cr.rating), c.has_car
from couriers c 
join orders o on c.id = o.courier 
join courier_review cr on o.id = cr.order_id 
group by c.has_car;


select avg(orev.rating) as rating, ct.name as category
from restaurants r 
join restaurant_cuisines rc on r.id = rc.restaurant 
join cuisine_types ct on rc.cuisine = ct.id
join orders o on r.id = o.restaurant 
join order_review orev on o.id = orev.order_id 
group by ct.name
having avg(orev.rating) > 4.4
order by rating desc;


select r.name, count(o.id)
from restaurants r 
join orders o on r.id = o.restaurant
join restaurant_cuisines rc on r.id = rc.restaurant 
join cuisine_types ct on rc.cuisine = ct.id 
where ct.name = 'italian'
group by r.name;




select count(o.*) as italian_orders
from orders o
where o.restaurant in
    (select r.id
    from restaurants r
    join restaurant_cuisines rc ON r.id = rc.restaurant
    join cuisine_types ct ON rc.cuisine = ct.id
    where ct.name = 'italian'

    except

    select r.id
    from restaurants r
    join restaurant_cuisines rc ON r.id = rc.restaurant
    join cuisine_types ct ON rc.cuisine = ct.id
    where ct.name <> 'italian');
    

select c.name, coalesce(sum(o.fee), 0) as total_earned
from orders o
right join couriers c on o.courier = c.id 
group by c.id
order by total_earned desc;


with canc as (
    select count(*) as cnt
    from orders
    where status = 'cancelled'
    )
select r.name,
       (count(o.id)::numeric / (select canc.cnt from canc)) * 100 as percentage_cancelled
from restaurants r
left join orders o on (r.id = o.restaurant)
                      and (o.status = 'cancelled')
group by r.id
order by percentage_cancelled desc;

