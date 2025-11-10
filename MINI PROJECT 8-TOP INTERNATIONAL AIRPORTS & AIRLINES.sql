
-- project about airport and airline

select * from `top 100 bussiest airports in the world - sheet2`;
SELECT * FROM `airline dataset updated - v2`;

-- Top Countries by Airport Count
-- airports are in the top 100 for each country, Listing countries with more than 2 airports
 
 select 
 country,count(*) as airports_count
 from `top 100 bussiest airports in the world - sheet2`
 group by country 
 having airports_count > 2
 order by airports_count desc
 ;
 
 
 -- Average Passenger Traffic by Country
-- the average number of passengers for airports in each country, Sorting by highest average
select country,round(avg(Passengers),2)as average_passenger_capacity
from `top 100 bussiest airports in the world - sheet2`
group by country
order by average_passenger_capacity desc ;

-- Most Crowded Cities
-- locations (cities) having more than one airport in the top 100
select location,count(*) as airport_count
from `top 100 bussiest airports in the world - sheet2`
group by location
having count(*)>1;

-- Passenger Share by Airport
 -- percentage of total passengers is handled by each airport, Add a column showing this share
select airport,sum(passengers) as total_passengers,
concat(round(sum(Passengers)*100.0/
(select count(passengers) from `top 100 bussiest airports in the world - sheet2`)
,2)
,'%')as percentage_of_passengers
from `top 100 bussiest airports in the world - sheet2`
group by airport
order by percentage_of_passengers desc;

-- Top 5 Airports by Traffic
 -- the top 5 airports by number of passengers, Including airport name, country, and passenger count.
 
select airport,country,sum(Passengers) as passengers_count 
from `top 100 bussiest airports in the world - sheet2`
group by airport,country
order by passengers_count  desc
limit 5;


SELECT * FROM `airline dataset updated - v2`;

-- Passenger Distribution Per Country
-- the total and average number of passengers per country, Sorting by total passengers descending.

select country, 
sum(Passengers) as total_no_of_passengers,
round(avg(passengers),2) as avg_no_of_passengers
from `top 100 bussiest airports in the world - sheet2`
group by country
order by total_no_of_passengers desc;


-- Rank vs Passengers
 -- Finding any airports where the rank does not strictly follow the passenger count (e.g., higher rank but fewer passengers than a lower-ranked airport).
 
select a1.airport,a1.`rank`,cast(replace(a1.passengers,',','')as unsigned) as passengers_1,
       a2.airport,a2.`rank`,cast(replace(a2.passengers,',','')as unsigned) as passengers_2
from   `top 100 bussiest airports in the world - sheet2` as a1                                  
join   `top 100 bussiest airports in the world - sheet2` as a2   
on    a1.`rank` > a2.`rank`
where 
cast(replace(a1.passengers,',','')as unsigned) < cast(replace(a2.passengers,',','')as unsigned) 
order by a1.`rank` ,a2.`rank` ;

-- Countries with Only One Top Airport
 -- Listing countries that have only one airport in the top 100 along with that airport's name and passenger count.
 select country,
         airport,
         cast(replace(passengers,',','')as unsigned)as pasengers_count
 from `top 100 bussiest airports in the world - sheet2` 
 where country in(
   select country
   from `top 100 bussiest airports in the world - sheet2`                 
   group by country
   having count(*)=1
 );
 
 
 -- Airport Codes by Country
 -- Listing all airport codes for each country in a single string (e.g., grouped using GROUP_CONCAT() if supported).
 
 
 select * from `top 100 bussiest airports in the world - sheet2`;
SELECT * FROM `airline dataset updated - v2`;

 select country,
 group_concat(distinct code order by code separator ',') as codes
 from `top 100 bussiest airports in the world - sheet2` as a1
 join
 `airline dataset updated - v2` as a2
 on
 a1.country = a2.`country name`
 group by country;
 
 -- Passenger Range Classification
 -- Classify airports into traffic categories:
 -- High (> 70 million)
-- Medium (40M - 70M)
-- Low (< 40 million)
-- Return the count of airports in each category.
 
 select 
 case 
 when  cast(replace(passengers,',','') as unsigned) > 70000000 then 'high'
 when  cast(replace(passengers,',','') as unsigned) between 40000000 and 70000000 then 'medium'
 else 'low'
 end as passenger_traffic,
count(*) as count_of_airport
 from `top 100 bussiest airports in the world - sheet2` 
 group by  passenger_traffic
 ;
 
-- airline 
 
 select * from `top 100 bussiest airports in the world - sheet2`;
 SELECT * FROM `airline dataset updated - v2`;
 -- Top 5 Busiest Airports
--  5 airports had the highest number of passenger departures
 
                                                                                    
  --  Delayed Flights by Continent
-- finding How many delayed flights originated from each continent, Sorting by highest count.
select continents,count(*) as delayed_flight_counts
from `airline dataset updated - v2`
where `flight status`= 'delayed'
group by Continents;


-- Age Group Distribution
-- Group passengers into age buckets (e.g., 0–18, 19–35, 36–60, 60+) and count the number of passengers in each.
select 
case
when age between 0 and 18 then '0-18'
when age  between 19 and 35 then '19-35'
when age between 36 and 60 then '36-60'
when age > 60 then '60+'
end as age_bucket,
count(*) as passenger_count
from `airline dataset updated - v2`
group by age_bucket
order by age_bucket ;

-- . Flight Status Breakdown by Country
-- For each country, how many flights were on-time, delayed, or canceled.

select `country name`,`flight status`,count(*) as flight_counts
from `airline dataset updated - v2`
where `flight status` in ('on time','delayed' ,'cancelled')               
group by `Country Name`,`flight status`;  

-- the average passenger age for each nationality, Return top 10 nationalities with highest average age

 select round(avg(AGE))as avg_age ,nationality
 from  `airline dataset updated - v2`
 group by nationality
 order by avg_age desc
 limit 10;
 
 -- . Most Visited Destination Airports
--  arrival airports received the most passengers, Show top 5.
select a1.`arrival airport`,count(a2.Passengers) as most_visited
from   `airline dataset updated - v2` as a1
join
`top 100 bussiest airports in the world - sheet2` as a2
on                                                          
a1.`Airport Name`=a2.Airport 
group by a1.`Arrival Airport`
order by most_visited desc;


-- For each pilot, how many flights did they operate,Return the top 10 busiest pilots.

select `pilot name`,count(*)as flight_counts
from `airline dataset updated - v2`
group by `pilot name`
order by flight_counts desc
limit 10 ; 

-- Passenger Gender Ratio per Continent
-- the gender distribution (M/F/Other) of passengers boarding from each continent
select gender,continents,count(*) as gender_counts
from `airline dataset updated - v2`
group by gender,continents;



 select * from `top 100 bussiest airports in the world - sheet2`;
 SELECT * FROM `airline dataset updated - v2`;

-- Assuming a flight is “domestic” if the country of departure matches the country of arrival, count domestic vs. international flights.
-- (Note: May need a JOIN with airport-country mapping if arrival country isn’t directly listed.)
select 
case
when a1.`Airport country code` = a2.code then 'domestic'
else 'international'
end as flight_type,
count(*) as flights                                                              
from `airline dataset updated - v2` as a1
join
`top 100 bussiest airports in the world - sheet2` as a2
on
a1.`airport country code`=a2.code
group by flight_type;


--  Flight Trends Over Time
--  the number of flights changed month-over-month, Group flights by month of Departure Date and show counts

select date_format(`departure date`,'%y-%m-01'),
count(*) as flight_count
from `airline dataset updated - v2`
group by  date_format(`departure date`,'%y-%m-01');

	





































 















 









