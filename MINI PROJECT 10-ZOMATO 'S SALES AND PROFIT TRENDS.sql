-- PROJECT ABOUT SALES AND PROFIT TRENDS OF ZOMATO 

select * from zomato_dataset;


--  Count total restaurants
 select count(restaurantname) as restaurant
 from zomato_dataset;
 
 --  List unique cities
 select distinct city
 from zomato_dataset;
 
 --  Restaurants by price range
 select restaurantname,price_range,count(*) as restaurant_count
 from zomato_dataset
 group by restaurantname,price_range
 order by restaurantname,price_range ;
 
 select price_range,count(*) as restaurants
 from zomato_dataset
 group by price_range;
 
 -- Average cost for two by city
 select city,round(avg(Average_Cost_for_two)) as average_cost
 from zomato_dataset
 group by city;

-- Restaurants offering table booking vs. online delivery
select restaurantname,count(has_table_booking) as table_booking ,count(has_online_delivery) as delivery_online
from zomato_dataset
group by restaurantname
order  by table_booking desc, delivery_online desc;

select has_table_booking,has_online_delivery,count(*) as restaurants
from zomato_dataset
group by has_table_booking,has_online_delivery;


-- Average rating per cuisine type
select avg(rating) as average_rating,cuisines
from  zomato_dataset
group by cuisines;

-- Top-rated delivery-ready restaurants
select is_delivering_now,count(*) as delivering_hotel_count
from zomato_dataset
where Is_delivering_now = 'yes'
group by Is_delivering_now;

select is_delivering_now,rating,restaurantname
from zomato_dataset
where Is_delivering_now = 'yes'
group  by rating,restaurantname
order by rating desc;

--  Total votes per restaurant
select restaurantid,restaurantname,votes 
from zomato_dataset
order by votes desc;

--  Restaurants with minimal cost but high rating
select min(average_cost_for_two) as average_cost,rating,restaurantname
from zomato_dataset
group by rating,restaurantname
order by rating desc;

select rating,restaurantname,Average_Cost_for_two
from zomato_dataset
where Average_Cost_for_two < 5 and rating > 3.0;


-- City-wise cuisine variety
select count(distinct(cuisines)) as cuisines,city
from zomato_dataset
group by city;






























 
 
 
 
 
 
 
 
 
 
 
 