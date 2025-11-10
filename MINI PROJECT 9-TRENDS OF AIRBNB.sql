select * from airbnb_open_data;

--  Top Neighbourhoods by Listings
-- neighbourhoods having the highest number of Airbnb listings, Returning the top 10.
select neighbourhood,count(*)as listings
from airbnb_open_data
group by neighbourhood
order by listings desc
limit 10;

-- Average Price by Room Type
-- the average nightly price for each room type

select 
round(avg(cast(replace(replace(price,'$',''),',','')as unsigned)))as price,
`room type` 
from airbnb_open_data
group by `room type`;


-- Listings per Host
-- listings does each host have, List the top 10 hosts with the most listings (calculated host listings count).

select `calculated host listings count`,count(*) as listings
from  airbnb_open_data
group by  `calculated host listings count`
order by  listings desc;

select `host id`,`host name`,`calculated host listings count`
from airbnb_open_data
group by `host id`,`host name`,`calculated host listings count`
order by `calculated host listings count` desc
limit 10;

--  Instant Bookable Rate
--  percentage of listings are instant_bookable (i.e., True vs. False)
select 
coalesce(instant_bookable,'unknown')as instant_bookable_status,
count(*) as book_count,
round(count(*)*100/(select count(*) from airbnb_open_data),2)as percentage
from airbnb_open_data
where instant_bookable is not null
group by instant_bookable_status;


select 
case 
when instant_bookable is null or length(trim(instant_bookable))=0 then 'UNKNOWN'
else instant_bookable
end as instant_booking_status,
count(*) as booking_count,
concat(round(count(*)*100/(select count(*) from airbnb_open_data),2),'%')as percentage
from airbnb_open_data
group by instant_booking_status;


-- Review Activity by Neighbourhood Group
-- the average reviews per month in each neighbourhood group
select  `neighbourhood group`,round(avg(`reviews per month`),2) as monthly_avg_review
from airbnb_open_data
where `neighbourhood group` is not null
group by `neighbourhood group`;


select 
case
when `neighbourhood group` is null or length(trim(`neighbourhood group`))=0 then 'UnKnown'
else `neighbourhood group`
end as neighbourhood_group,
round(avg(`reviews per month`),2)as monthly_review_avg
from airbnb_open_data
group by `neighbourhood group`
;

--  Minimum Nights Requirement
-- the average minimum nights stay across different room types
select `room type`,round(avg(`minimum nights`),2)as avg_minimum_nights
from airbnb_open_data
group by `room type`
order by avg_minimum_nights desc;	

--  Listings with Zero Reviews
--  listings have zero number of reviews
select count(*) as listings
from airbnb_open_data
where `number of reviews` is null 
;


--  Cancellation Policy Distribution
--  listings fall under each cancellation_policy
select
case
when cancellation_policy is null or length(trim(cancellation_policy))= 0 then 'UNKNOWN'
else cancellation_policy
end as cancellation_policy_status,
count(*) as listings_of_cp 
from airbnb_open_data
group by cancellation_policy ;


-- Top Hosts with Verified Identity
-- Listing the top 5 hosts with verified identity (host_identity_verified = 'verified') having the most listings
select 
`host name`,
host_identity_verified,
count(*) as listings_of_verified
from airbnb_open_data
where host_identity_verified = 'verified'
group by `host name`
order by listings_of_verified desc
limit 5;

-- Price Ranges
-- Group listings into price buckets (e.g., <$50, $50–$100, $100–$200, >$200) and count listings in each.
select 
case 
	when (cast(replace(replace(price,'$',''),',','')as unsigned)<50) then '<$50'
	when (cast(replace(replace(price,'$',''),',','')as unsigned)>=50 and cast(replace(replace(price,'$',''),',','')as unsigned)< 100) then '$50 - $99'
	when (cast(replace(replace(price,'$',''),',','')as unsigned)>=100 and cast(replace(replace(price,'$',''),',','')as unsigned)<200) then '$100 - $199'
	when (cast(replace(replace(price,'$',''),',','')as unsigned)>=200 and cast(replace(replace(price,'$',''),',','')as unsigned)<500) then '$200-$499'
	when (cast(replace(replace(price,'$',''),',','')as unsigned)>=500 and cast(replace(replace(price,'$',''),',','')as unsigned)<1000) then '$500-$999'
else 'out_of_range'
end as price_range,
count(*) as price_listings
from airbnb_open_data
where price is not null and price != ''
group by price_range;



select * from airbnb_open_data;
-- . Extract Year from Last Review
--  listings received a review in each year? Use last review date to extract year.
select 
case 
when year(str_to_date(`last review`,'%m/%d/%Y')) is null 
or year(str_to_date(`last review`,'%m/%d/%Y')) =0 then 'unknown'
else cast(year(str_to_date(`last review`,'%m/%d/%Y'))as char)       -- to set unknown and date in a same column
end as review_year,
count(*) as listings
from airbnb_open_data
where `last review` is not null
group by review_year
order by listings desc;



-- Listings with Missing House Rules
-- percentage of listings have NULL or empty house_rules

select 
count(*) as listings,
round
(100.0 * sum(case
when house_rules is null or trim(house_rules)='' then 1
else 0
end)/count(*),2) as empty_house_rules
from airbnb_open_data
;

-- . Average Review Score by Country
--   the average review rate number for each country
select 
case 
when country is null or length(trim(country))=0 then 'unknown'
else country
end as score_by_country,
avg(`review rate number`) as avg_review
from airbnb_open_data
group by 
case 
when country is null or length(trim(country))=0 then 'unknown'
else country
end;

--  Monthly Review Trends
-- the average reviews per month changed over time? (group by month/year of last review)
select 
case
when (STR_TO_DATE(`last review`,'%m/%d/%Y')) is null then 'unknown'
else date_format((STR_TO_DATE(`last review`,'%m/%d/%Y')),'%Y-%m')
end as reviewed_months,
round(avg(`reviews per month`),2)as avg_review_per_month
from airbnb_open_data
where `last review` is not null
and `reviews per month`>0
group by reviewed_months
order by avg_review_per_month desc; 

-- Correlation Between Price and Availability
-- Is there a relationship between price and availability 365? Return average availability per price range.
select concat(floor(price/50)*50,'-',floor(price/50)*50 + 49) as price_range,
round(avg(`availability 365`),2)as avg_availability
from airbnb_open_data
group by price_range
order by avg_availability desc;                                                       -- doubt

set session sql_mode=(select replace(@@sql_mode,'only_full_group_by',''));


-- Listings Built Before 2010
-- listings were built (Construction year) before the year 2000? What is their average price
select `Construction year`,
round(avg(cast(replace(price,'$','')as unsigned)),2) as avg_price,
count(*) as listings_built
from airbnb_open_data
where `construction year`<2010
group by `Construction year`
order by  listings_built desc;


-- Top 5 Most Expensive Verified Listings
-- the 5 most expensive listings (price) where host_identity_verified = 'verified', including host and neighbourhood info.

select `host name`,neighbourhood,price
from airbnb_open_data
where host_identity_verified = 'verified'
group by price,`host name`,neighbourhood
order by price desc
limit 5 ;

-- Service Fee Analysis
-- the average service fee as a percentage of price per room type

select `room type`,
round(avg(cast(replace(`service fee`,'$','')as decimal(10,2))/
nullif(cast(replace(`price`,'$','') as decimal(10,2)),0)*100),2) as avg_service_fee        -- doubt
from airbnb_open_data
group by `room type`
;


 -- Frequent Reviewers
-- Identifying listings with more than 100 number of reviews and an average reviews per month greater than 3.

SELECT 
    `id`,
    `room type`,
    `number of reviews`,
    ROUND(AVG(`reviews per month`), 2) AS avg_reviews_per_month
FROM 
    airbnb_open_data
GROUP BY 
    `id`, `room type`, `number of reviews`
HAVING 
    `number of reviews` > 100
    AND avg_reviews_per_month > 3;

-- License Compliance
-- listings are missing a license value? What is the average price of licensed vs unlicensed listings

select count(*) as listings_null
from airbnb_open_data
where license is null;                                                    -- doubt















