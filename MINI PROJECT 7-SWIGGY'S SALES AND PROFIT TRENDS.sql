-- PROJECT ABOUT SALES TRENDS OF SWIGGY

SELECT * FROM SWIGGY;

-- Top Rated Restaurants by City
SELECT city,Restaurant,max(`Avg ratings`) as top_rated
FROM swiggy
group by city,restaurant
order by top_rated desc;

-- Most Common Cuisine per City
select city,`food type`,count(distinct restaurant)as count_of_cuisine
from swiggy
group by city,`food type`                                                  
order by count_of_cuisine desc;




/* Affordable Yet Popular 
List restaurants with average price less than 300 but total ratings more than 1000 */

with avg_price as(
select Restaurant,city,avg(price)as average_price
from swiggy
group by city,restaurant), ratings as (select city,restaurant,sum(`total ratings`)as total_ratings
from swiggy
group by city,restaurant)

select a.city,r.restaurant,total_ratings,average_price
from avg_price as a
inner join ratings as r
on a.city=r.city and a.restaurant=r.restaurant
where average_price < 300 and total_ratings > 1000;

with cte_1 as(select Restaurant,city,avg(price)as average_price,sum(`total ratings`)as total_ratings
from swiggy
group by city,restaurant)

select * from cte_1
where average_price < 300 and total_ratings > 1000
;


SELECT sc.city, sc.`food type`, sc.restaurant_count
FROM (
    SELECT city, `food type`, COUNT(DISTINCT restaurant) AS restaurant_count
    FROM swiggy
    GROUP BY city, `food type`
) AS sc
JOIN (
    SELECT city, MAX(restaurant_count) AS max_count                                
    FROM (
        SELECT city, `food type`, COUNT(DISTINCT restaurant) AS restaurant_count
        FROM swiggy
        GROUP BY city, `food type`
    ) AS counts_per_city
    GROUP BY city
) AS max_counts
ON sc.city = max_counts.city AND sc.restaurant_count = max_counts.max_count;

-- Affordable Yet 
select restaurant,`Avg ratings`,price
from swiggy
where price < 300 
group by restaurant,price,`Avg ratings`             
order by `Avg ratings` desc;

-- Average Delivery Time per Area
select area,round(avg(`delivery time`)) as avg_delivery_time
from swiggy
group by area;

--  "the average food price in each city, and which city has the highest and lowest average"
WITH average_prices AS (
    SELECT city, ROUND(AVG(price)) AS avg_price
    FROM swiggy
    GROUP BY city
)

SELECT
    (SELECT city FROM average_prices ORDER BY avg_price DESC LIMIT 1) AS city,
    (SELECT avg_price FROM average_prices ORDER BY avg_price DESC LIMIT 1) AS highest_avg_price,
    (SELECT city FROM average_prices ORDER BY avg_price ASC LIMIT 1) AS city,
    (SELECT avg_price FROM average_prices ORDER BY avg_price ASC LIMIT 1) AS lowest_avg_price;


--  "Finding restaurants with ratings above 4.5 but with fewer than 100 ratings."
select restaurant ,`avg ratings`,`total ratings`
from swiggy
where `avg ratings` > 4.5 and `total ratings` < 100
;


-- "trend showing faster delivery times correlating with higher ratings"
 -- (Output average delivery time grouped by rating ranges e.g., 3-4, 4-4.5, 4.5+)
 
 select
 case 
 when `delivery time` >= 10 and `delivery time` <= 50 then '5.1 and above' 
 when `delivery time` >= 51 and `delivery time` <= 60 then '4.0 - 5.0'  
 when `delivery time` >= 61 and `delivery time`  <= 70 then '1.0 - 3.0' 
 when `delivery time` >= 71 and `delivery time` <=100 then 'poor'
 else 'no_ratings'
 end as ratings,
 round(avg(`delivery time`)) as avg_delivery_time
 from swiggy
 group by ratings
 order by avg_delivery_time ;
 
 
 -- "the average rating and total number of ratings for each city"
select city,round(avg(`avg ratings`),2) as avg_ratings,sum(`total ratings`) as total_ratings
from swiggy
group by city ;


-- Duplicate Restaurants Across Cities
--  "restaurants with the same name in multiple cities"
select restaurant,
group_concat(distinct city order by	city separator ',') as cities,
count(distinct city)as city_count
from swiggy
group by restaurant
having city_count > 1;

-- Top Performing Areas
-- "5 areas have the highest average ratings across all their restaurants "
select round(avg(`avg ratings`),2) as avg_ratings,restaurant
from swiggy
where `avg ratings` is not null
group by restaurant 
order by avg_ratings desc
limit 5 ;











 
 
 
 
 
 
 
 
 
 






	


