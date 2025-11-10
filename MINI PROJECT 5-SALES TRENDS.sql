-- PROJECT ON SALES TREND:

SHOW DATABASES;
USE new_schema;

SHOW TABLES;
SELECT * FROM `Sales - Superstore (1)`;

-- TOTAL SALES BY REGION
SELECT REGION,CONCAT('Rs.',ROUND(SUM(SALES),2)) AS TOTAL_SALES
FROM `SALES - SUPERSTORE (1)`
GROUP BY REGION;

-- PROFIT AND SALES TREND BY CATEGORY
SELECT CATEGORY,ROUND(SUM(PROFIT),2) AS PROFIT,ROUND(SUM(SALES),2) AS SALES
FROM `sales - superstore (1)`
GROUP BY CATEGORY;

select *
from `sales - superstore (1)`;

-- TOP 5 PROFITABLE SUBCATEGORY
SELECT SUBCATEGORY,SUM(PROFIT) AS PROFIT
FROM `sales - superstore (1)`
GROUP BY SUBCATEGORY
ORDER BY PROFIT DESC
LIMIT 5;

-- ORDER VOLUME VS PROFITABILITY
SELECT COUNT(*) AS ORDERS,SUM(PROFIT)
FROM `sales - superstore (1)`;

-- AVERAGE DISCOUNT BY SEGMENT
SELECT SEGMENT,CAST(AVG(DISCOUNT)AS DECIMAL(5,2)) AS DISCOUNT
FROM `sales - superstore (1)`
GROUP BY SEGMENT;

-- CITIES WITH NEGATIVE PROFIT
SELECT CITY,SUM(PROFIT) AS PROFIT
FROM`sales - superstore (1)`
GROUP BY CITY
HAVING PROFIT <0
;

SELECT * FROM `sales - superstore (1)`;

-- SALES GROWTH OVERTIME
SELECT Subcategory,SUM(SALES) AS SALES
FROM `sales - superstore (1)`
GROUP BY SUBCATEGORY 
ORDER BY SALES;

SELECT  date_format(ORDERDATE,'%Y-%m-01') AS YEARLY_PROFIT,DATE_FORMAT(ORDERDATE,'%Y-%m-01')AS MONTHLY_PROFIT,SUM(SALES)AS SALES
FROM `sales - superstore (1)`
GROUP BY  YEARLY_PROFIT,MONTHLY_PROFIT
;

SELECT 
  YEAR(OrderDate) AS Yr, 
  MONTH(OrderDate) AS Mo, 
  SUM(Sales) AS MonthlySales 
FROM `sales - superstore (1)`
GROUP BY Yr, Mo 
ORDER BY Yr, Mo;


WITH MonthlySales AS (
  SELECT 
    SUBSTR(OrderDate) AS Yr, 
    MONTH(OrderDate) AS Mo, 
    SUM(Sales) AS MonthlySales
  FROM `sales - superstore (1)`
  GROUP BY Yr, Mo
)
SELECT
  Yr,
  Mo,
  MonthlySales,
  LAG(MonthlySales) OVER (ORDER BY Yr, Mo) AS PrevMonthSales,
  ROUND(
    (MonthlySales - LAG(MonthlySales) OVER (ORDER BY Yr, Mo)) 
    / LAG(MonthlySales) OVER (ORDER BY Yr, Mo) * 100, 2
  ) AS GrowthPercent
FROM MonthlySales
ORDER BY Yr, Mo;

describe `sales - superstore (1)`;
select date_format(orderdate,'%y-%m-%d')
from `sales - superstore (1)`;

alter table `sales - superstore (1)`
modify column orderdate date;

select str_to_date(orderdate,'%y-%m-%d')
from `sales - superstore (1)`
;



-- DISCOUNT IMPACT ON PROFIT

SELECT 
 CASE 
  WHEN DISCOUNT = 0 THEN 'NO DISCOUNT'
  WHEN DISCOUNT BETWEEN 0.01 and 0.1 THEN '0-10%'
  WHEN DISCoUNT BETWEEN 0.11 and 0.2 THEN '11-20%'
  WHEN DISCOUNt BETWEEN 0.21 and 0.3 THEN '21-30%'
  ELSE '31%+'
END AS DISCOUNT_RANGE,
COUNT(*) as transactions,
sum(PROFIT) AS total_PROFIT,
AVG(profit)AS avg_DISCOUNT
from`sales - superstore (1)`
group by discount_range
order by discount_range ;

SELECT * FROM  `sales - superstore (1)`;

-- SALES PER SHIPMODE
SELECT SHIPMODE,SUBCATEGORY,SUM(PROFIT) AS PROFIT,SUM(SALES)AS SALES 
FROM `sales - superstore (1)`
GROUP BY SHIPMODE,SUBCATEGORY;

-- profitability ratio by state
SELECT STATE,ROUND(PROFIT/NULLIF(SALES,0),2) AS PROFIT_RATIO
FROM `sales - superstore (1)`
GROUP BY STATE,SALES,PROFIT;

SELECT STATE,ROUND(SUM(SALES)/SUM(PROFIT),2) AS PROFIT_RATIO
FROM `sales - superstore (1)`
GROUP BY state;

 SELECT YEAR(CAST(OrderDate AS DATE))AS YR, SUM(Sales) AS MonthlySales 
 FROM `sales - superstore (1)`
 GROUP BY YEAR(CAST(OrderDate AS DATE))
 ORDER BY YR;
 
 describe `sales - superstore (1)`;
 
 SELECT OrderDate AS Yr
 FROM `sales - superstore (1)`;

ALTER TABLE `sales - superstore (1)` 
MODIFY OrderDate Date;

ALTER TABLE `sales - superstore (1)`
ADD COLUMN OrderDate_backup VARCHAR(255);

UPDATE `sales - superstore (1)`
SET OrderDate_backup = OrderDate;

UPDATE `sales - superstore (1)`
SET OrderDate = STR_TO_DATE(OrderDate, '%m/%d/%Y');

ALTER TABLE `sales - superstore (1)`
MODIFY OrderDate DATE;



