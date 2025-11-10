-- project about Global job trends

select* from job_descriptions;

-- Top Hiring Locations
-- Finding Which 5 cities (Location) have the highest number of job postings
select location,count(*) as count_of_posting
from job_descriptions
where location IS NOT NULL AND LOCATION !=''
group by location
order by count_of_posting desc
LIMIT 5;

describe job_descriptions;

-- Job Role Demand
-- the top 10 most common job Roles across all postings?
SELECT ROLE,COUNT(*) AS ROLE_COUNT
from job_descriptions
GROUP BY ROLE
ORDER BY ROLE_COUNT DESC
LIMIT 10;


-- Average Required Experience by Role
-- the average number of years of Experience required for each Role
select role,round(avg(experience),1) as avg_experience
from job_descriptions
group by role
order by avg_experience desc;

-- Company Size Distribution
-- finding How many job postings fall under each Company Size
SELECT `COMPANY SIZE`,COUNT(*) AS JOB_POSTINGS
FROM job_descriptions
GROUP BY `COMPANY SIZE`
ORDER BY JOB_POSTINGS DESC;

-- Work Type Preferences
-- distribution of job postings by Work Type (e.g., Full-time, Part-time, Contract)
SELECT `WORK TYPE`,COUNT(*) AS POSTINGS_COUNTS
FROM job_descriptions
WHERE `WORK TYPE` IS NOT NULL
GROUP BY `WORK TYPE`
ORDER BY POSTINGS_COUNTS DESC;

-- Country-wise Job Distribution
-- finding How many job postings exist per Country
SELECT COUNTRY,COUNT(*) AS POSTINGS_COUNTS
FROM job_descriptions
GROUP BY COUNTRY
ORDER BY COUNTRY,POSTINGS_COUNTS DESC;


-- Monthly Job Posting Trends
-- job postings were made in each month? (Extract month from Job Posting Date)
SELECT date_format(`JOB POSTING date`,'%Y-%m')AS posting_months,COUNT(*)AS POSTINGS
FROM job_descriptions
where `JOB POSTING date` is not null
GROUP BY posting_months
order by posting_months;

SELECT 
date_format(str_to_date(`JOB POSTING date`,'%Y-%m-%d'),'%Y-%m')AS posting_months,COUNT(*)AS POSTINGS
FROM job_descriptions
where `JOB POSTING date` is not null
GROUP BY posting_months
order by posting_months;

-- Jobs with Gender Preference
-- jobs having specific Preference values: "Only Male", "Only Female", or "Both"
select preference,count(*) as count_wise_gender
from job_descriptions
where preference in ('male','female','both')
group by preference
order by count_wise_gender;


-- Most Popular Job Titles
-- 5 Job Titles appear most frequently
select `job title`,count(*) as frequently_appeared
from job_descriptions
group by `job title`
order by frequently_appeared desc
limit 5 ;


-- Company-wise Posting Count
-- Listing the top 10 companies (Company Name) with the highest number of job postings.
select company,count(*) as job_postings
from job_descriptions
group by Company
order by job_postings desc
limit 10;


select* from job_descriptions;
-- Salary Range Normalization
-- Extracting minimum and maximum values from the Salary Range column and calculate the average salary per job posting.
 -- (Assuming salary stored as text like "40,000 - 60,000") 

select
   role,
   min(min_salary) as min_salary,
   max(max_salary) as max_salary,
   round(avg((min_salary+max_salary)/2)) as avg_salary
from
(  
select 
   role, 
   cast(replace(replace(substring_index(`salary range`,'-',1),'$',''),'k','') as unsigned)*1000 as min_salary,
   cast(replace(replace(substring_index(`salary range`,'-',-1),'$',''),'k','') as unsigned)*1000 as max_salary
   from job_descriptions
   where `salary range` is not null
   AND `salary range` REGEXP '^\\$[0-9]+K *- *\\$[0-9]+K$'
   )as salary_data
   group by role
   order by avg_salary desc
   limit 10;
   

-- Most Demanded Skills
-- Break down the Skills column (comma-separated), normalize it, and identify the top 10 most requested skills across all postings.

select role,skills,count(*) as skills_count
from job_descriptions
group by role,skills
order by skills_count desc
limit 10 ;

WITH RECURSIVE skill_split AS (
  SELECT 
    `job id`,
    TRIM(SUBSTRING_INDEX(skills, ',', 1)) AS skill,
    SUBSTRING(skills, LENGTH(SUBSTRING_INDEX(skills, ',', 1)) + 2) AS rest
  FROM job_descriptions
  WHERE skills IS NOT NULL

  UNION ALL

  SELECT 
    `job id`,
    TRIM(SUBSTRING_INDEX(rest, ',', 1)) AS skill,
    SUBSTRING(rest, LENGTH(SUBSTRING_INDEX(rest, ',', 1)) + 2)
  FROM skill_split
  WHERE rest != ''
)

SELECT 
  LOWER(skill) AS skill,
  COUNT(*) AS skill_count
FROM skill_split
WHERE skill IS NOT NULL AND skill != ''
GROUP BY LOWER(skill)
ORDER BY skill_count DESC
LIMIT 10;

-- Jobs Missing Key Fields
-- finding How many job postings are missing one or more of these: Qualifications, Skills, or Benefits 
  
  select qualifications,skills,benefits
  from job_descriptions
  where qualifications is null
   or skills is null
   or benefits is null;

                                                                           
SELECT `job id`,COUNT(*) AS count_of_missing
FROM job_descriptions
WHERE qualifications IS NULL OR TRIM(qualifications) = ''
   OR skills IS NULL OR TRIM(skills) = ''
   OR benefits IS NULL OR TRIM(benefits) = ''
group by `job id`;

-- Geographic Job Density
-- Finding the top 5 cities (by Location) with the highest job density based on Latitude and Longitude proximity — simulate clustering by rounding coordinates.
select location ,round(latitude,2)as latitude,round(longitude,2)as longitude,count(*) as high_job_density
from job_descriptions
group by location,latitude,longitude
order by high_job_density desc
limit 5 ;

--  Job Postings by Portal
--  Job Portal has the most postings and what is the average salary range for jobs posted there
select `job portal`,
role,
round(avg(minimum_salary+maximum_salary)/2) as avg_salary,
count(*) as most_postings
from 
(
select `job portal`,
role,
cast(replace(replace(replace(substring_index(`salary range`,'-',1),'$',''),'k',''),',','')as unsigned)*1000 AS MINIMUM_SALARY,
cast(replace(replace(replace(substring_index(`salary range`,',',1),'$',''),'k',''),',','')as unsigned)*1000 as maximum_salary
from job_descriptions
)as avg_of_salary
group by `job portal`,role
order by most_postings desc;

-- Average Experience and Salary by Company Size
-- average Experience required and average Salary (from parsed Salary Range) for each Company Size category

with experience_size as(
		select 
        `company size`,
		cast(replace(substring_index(experience,'to',1),'years','')as unsigned) as minimum_experience,
		cast(replace(substring_index(experience,'to',-1),'years','')as unsigned) as maximum_experience
		from job_descriptions
),
  avg_salary as (
		select
        `company size`,
		cast(replace(replace(substring_index(`salary range`,'-',1),'$',''),'k','')as unsigned)*1000 as minimum_salary,
		cast(replace(replace(substring_index(`salary range`,'-',-1),'$',''),'k','')as unsigned)* 1000 as maximum_salary
		from  job_descriptions
)
	
select 
esize.`company size`,
round(avg(minimum_salary+maximum_salary)/2) as average_salary,
round(avg(minimum_experience+maximum_experience)/2) as average_experience
from experience_size as esize
join avg_salary as asalary
on esize.`company size`=asalary.`company size`
group by esize.`company size`
order by esize.`company size` desc;                                                                 -- doubt

select 
 asal.`company size`,
 round(avg(asal.minimum_salary+asal.maximum_salary)/2) as avg_salary,
 round(avg(aex.minimum_experience+aex.maximum_experience)/2) as avg_experience
from 
(
select 
`company size`,
cast(replace(replace(substring_index(`salary range`,'-',1),'$',''),'k','')as unsigned)*1000 as minimum_salary,
cast(replace(replace(substring_index(`salary range`,'-',1),'$',''),'k','')as unsigned)*1000 as maximum_salary
from 
job_descriptions
) as asal	
join
(
select 
`company size`,
cast(replace(substring_index(experience,'to',1),'years','')as unsigned)as minimum_experience,
cast(replace(substring_index(experience,'to',1),'years','')as unsigned) as maximum_experience
from  job_descriptions
)as aex
on
asal.`Company Size`=aex.`company size`
group by `Company Size`
order by `Company Size` desc ;



--  Jobs with No Contact Info
-- Listing all job postings that are missing both Contact Person and Contact fields.

select
`role`,
 count(*) as count_of_missing
from job_descriptions
where 
(trim(`contact person`)=' ' or `Contact Person` is null)
and                                                                                     
(trim(contact) = ' '  or contact is null)
group by `role`;



-- Gender Preference Impact on Roles
-- distribution of Preference values for each Role: For example, how many "Software Developer" jobs specify "Only Male", "Only Female", or "Both"

select
`job title`,
preference,
count(*) as count_of_role
from job_descriptions
where preference in ('male','female','both')
group by `job title`,preference
order by `job title`;


select
`job title`,
 role,
preference,
count(*) as count_of_role
from job_descriptions
group by role, `job title`,preference
order by `job title`,
case
   when `Preference`='male' then 1
   when `Preference`='female' then 2
   when `Preference`='both' then 3
   else 4
end ;   
   

--  Keyword Frequency in Job Descriptions
--  10 keywords (like “Python”, “Excel”, “Management”) occur most frequently in the Job Description column
 -- (using text processing or regex logic.) 
 
SELECT 'python' as keyword,count(*) as frequency
from job_descriptions
where  `job description` like '%python%'
union all
SELECT 'excel' as keyword,count(*) as frequency
from job_descriptions
where `job description` like  '%excel%'
union all 
SELECT 'management' as keyword ,count(*) as frequency
from job_descriptions
where `job description` like  '%management%'
order by frequency desc;
 
 
 --  Latest Postings by Country
-- For each Country, find the most recent job posting (latest Job Posting Date) with full details (job title, company, salary, etc.)
 select *
 from (
 select *,
  row_number() over (partition by country order by  `job posting date`desc) as rn
  from job_descriptions
 )as rn
 where rn =1;
 
 
 
























































