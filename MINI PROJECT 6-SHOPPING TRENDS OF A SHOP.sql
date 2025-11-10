select * from 
shopping_trends_updated;

-- Top Categories by Revenue
-- item categories generated the highest total revenue, Listing top 5
select `item purchased`,category,sum(`purchase amount (usd)`)as total_revenue
from shopping_trends_updated
group by `item purchased`,category
limit 5;

-- Average Spend by Subscription Status
-- the average purchase amount for subscribed vs non-subscribed customers
select `Subscription Status`,
round(avg(`purchase amount (usd)`),2) as avg_purchase_amt,
count(*) as sub_vs_non_sub
from  shopping_trends_updated
group by `Subscription Status`;


-- Most Common Purchase Frequency
-- the most common purchase frequency among customers, Showing the count of customers per frequency type
select `frequency of purchases`,count(*)  as count_of_customers
from shopping_trends_updated
group by `frequency of purchases`;


-- Discount Impact on Review Ratings
-- significant difference in average review ratings between purchases with discounts and without
select `discount applied`,round(avg(`Review Rating`),2) as avg_rating,count(*) as with_discount_without_discount 
from shopping_trends_updated
group by `discount applied`;

-- Seasonal Purchase Trends
-- season saw the highest total purchase amount, Return total revenue per season
select season,sum(`Purchase Amount (USD)`) as total_revenue
from shopping_trends_updated
group by season
order by total_revenue desc;


-- Identifying customers with more than 5 previous purchases and an average purchase amount above $200
select `previous purchases`,`purchase amount (usd)`
from shopping_trends_updated
where cast( `previous purchases` as unsigned)>5 and
 cast(`purchase amount (usd)` as decimal(10,2))>200;

SELECT 
  MAX(CAST(`previous purchases` AS UNSIGNED)) AS max_previous_purchases,
  MAX(CAST(`purchase amount (usd)` AS DECIMAL(10,2))) AS max_purchase_amount
FROM shopping_trends_updated;                                                                        

SELECT 
    `customer id`,
    COUNT(*) AS total_purchases,
    AVG(CAST(`purchase amount (usd)` AS DECIMAL(10,2))) AS avg_purchase_amount
FROM shopping_trends_updated
GROUP BY `customer id`
HAVING total_purchases > 5 
   AND avg_purchase_amount > 200;
   
   
   -- Color & Size Popularity by Category
--  size and color combinations are most popular for each item category? Show top 3 per category.

select color,size,category,count(*) as no_of_times
from shopping_trends_updated
group by category,color,size
;

select color,size,category,count(*) as no_of_times
from (
      select  color,size,category,count(*) as no_of_times,
      rank() over(partition by category order by count(*)desc)as rn
      from shopping_trends_updated                                         
	  group by  color,size,category
) as ranked
where rn <=3
order by category,rn;



SELECT color, size, category, no_of_times
FROM (
    SELECT 
        color, 
        size, 
        category, 
        COUNT(*) AS no_of_times,
        RANK() OVER (PARTITION BY category ORDER BY COUNT(*) DESC) AS rank_in_category
    FROM shopping_trends_updated
    GROUP BY category, color, size
) AS ranked
WHERE rank_in_category <= 3
ORDER BY category, rank_in_category
limit 3;

-- For each gender,  the top 2 most used payment methods
(select gender,`payment method`,count(*) as counts
from shopping_trends_updated
where gender = 'female'
group by gender,`payment method`
order by counts desc
limit 2)
 
 union all
 
 (select gender,`payment method`,count(*) as counts
from shopping_trends_updated
where gender = 'male'
group by gender,`payment method`
order by counts desc
limit 2);

select gender,`payment method`,counts
from (
     select gender,`payment method`,count(*) as counts,
     row_number() over(partition by gender order by count(*) desc) as rn
	from shopping_trends_updated
    group by gender,`payment method`
) as ranked
where rn <=2;

-- Comparing the average purchase amount for transactions where promo codes were used vs where they weren’t.
 select round(avg(`purchase amount (usd)`),2) as avg_amt,`promo code used`,count(*) as transaction_count
 from  shopping_trends_updated
 where `promo code used` in ('yes','no')
 group by `promo code used`;

-- Shipping Type Preference by Location
-- For each location, which shipping type is most frequently selected? Showing the most common shipping type per location

select `Shipping Type`,location,count(*) as most_frequent_shipping
from  shopping_trends_updated
group by  `Shipping Type`,location
order by  most_frequent_shipping desc;


select `Shipping Type`,location, most_frequent_shipping
from (
select `Shipping Type`,location,count(*) as most_frequent_shipping,
row_number() over(partition by location order by count(*) desc)as rn
from  shopping_trends_updated
group by  `Shipping Type`,location
)as ranked
where rn =1
order by location; 


















