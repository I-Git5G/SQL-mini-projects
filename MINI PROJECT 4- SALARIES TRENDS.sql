-- PROJECT ABOUT SALARIES TRENDS


 select * from `salaries-2025-08-28`;
 
  -- Counting Total Job Records
  select count(job_title) as job_title_count
  from `salaries-2025-08-28`;
  
  -- Listing Unique Job Titles
  select count( distinct job_title ) as total_job_records
  from `salaries-2025-08-28`;	
  
 -- Counting Postings per Job Title
 select job_title,count(*) as job_title_count
 from  `salaries-2025-08-28`
 group by job_title
order by count(*) desc;


 select * from `salaries-2025-08-28`;
 
 -- Average Salary by Job Title
select job_title,
concat('Rs.',(round(avg(salary),2)))as average_salary
from `salaries-2025-08-28`
group by job_title;

-- Salary Range (Min/Max) by Location
select min(salary),max(salary),country
from `salaries-2025-08-28`
group by country;

alter table  `salaries-2025-08-28`
add column  salary int ;



update `salaries-2025-08-28`
set salary= floor(rand() * (100000-40000 +1)+40000);

SET SQL_SAFE_UPDATES = 0;

UPDATE `salaries-2025-08-28`
SET salary = FLOOR(RAND() * (100000 - 40000 + 1) + 40000);

set sql_safe_updates = 0;

update `salaries-2025-08-28`
set salary = floor(rand()*(100000-40000+1)+40000);

set sql_safe_updates=1;

 -- Average Salary by Company Rating
 select floor(avg(salary)) as average_salary,company_rating,job_title
 from  `salaries-2025-08-28`
 group by company_rating,job_title
 order by company_rating
 ;
 select job_title,
 case
 when company_rating between '1' and '2.0' then avg(salary)
 when company_rating between '2.1' and '3.0'then avg(salary)
 when company_rating between '3.1' and '4.0' then avg(salary)
 when company_rating between '4.1' and '5.0' then avg(salary)
 else 'unknown'
end as salary_per_rating
from `salaries-2025-08-28`
group by job_title;

 

-- Counting Records per Company
select count(*) as count_of_company,company
from `salaries-2025-08-28`
group by company
order by count(*) desc;

--  Top 5 Highest Paying Locations
select round(avg(salary)) as high_paid_salary,company,country
from `salaries-2025-08-28`
group by country,company
order by high_paid_salary desc	
limit 5;

-- Salary Distribution in Salary Brackets
select job_title,company,
case 
 when salary < 50000 then '0 - 50k'
 when salary > 50000 then '50k-100k'
 else 'unknown'
 end as salary_range,count(*) as count 
 from `salaries-2025-08-28`
 group by job_title,company,salary_range
 order by company;
 
 
 -- Median Salary by Job Title 
with ranked_salaries as(
 select job_title,
 row_number() over(partition by job_title order by salary) as rn,
 count(*)  over(partition by job_title) as cnt
 from `salaries-2025-08-28`),
 
 medians as(
  select job_title,salary
  from ranked_salaries
  where (cnt %2 =1 and rn=(cnt+1)/2)
  or
  (cnt%2=0 and (rn=cnt/2 or cnt/2+1))
  )
  
  select job_title,round(avg(salary),2) as median_salary
  from medians 
  group by job_title;
 











	
  
  
  
  
  
  
  