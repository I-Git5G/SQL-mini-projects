-- PROJECT ABOUT ATHLETE EVENTS


SHOW DATABASES;
USE NEW_SCHEMA;

CREATE table ATHLETE_EVENTS(
ID int PRIMARY KEY,
Name VARCHAR(100),
Sex VARCHAR(1),	
Age INT,
Height INT,
Weight INT,
Team VARCHAR(100),
NOC VARCHAR(3),
Games VARCHAR(50),
Year INT,
Season VARCHAR(10),	
City VARCHAR(50),
Sport VARCHAR(50),
Event VARCHAR(100),	
Medal VARCHAR(20)
 );
 
 
SHOW VARIABLES LIKE 'SECURE_FILE_PRIV';
select user();

Select * from athlete_events;
select * from noc_regions;

-- Counting total number of athletes
select count(*) as total_no_athletics
from athlete_events
where sport = 'athletics'
;

-- Listing all unique sports played in the Olympics.
select distinct(sport)
from athlete_events;

-- . Finding the top 5 most frequent sports in Olympic history.
select sport
from athlete_events
group by sport
order by sport desc
limit 5 ;

select sport,count(*) as freq
from athlete_events
group by sport
order by freq desc;

-- Counting how many male and female athletes participated.
select count(*) as male,
(
select count(*)
from athlete_events
where sex='F'
)AS FEMALE
FROM athlete_events
WHERE SEX='M'
;

SELECT SEX,COUNT(*) AS COUNT
FROM athlete_events
GROUP BY SEX;

Select * from athlete_events;
select * from noc_regions;

-- Finding the number of athletes from each region (country)
SELECT NAME,SPORT,COUNT(*) AS COUNT
FROM athlete_events             -- how many times each player participated
WHERE SPORT='ATHLETICS'
GROUP BY Name;

SELECT REGION,COUNT(*) AS COUNT
FROM athlete_events
JOIN
noc_regions
ON
athlete_events.NOC=noc_regions.NOC
WHERE SPORT='ATHLETICS'
GROUP BY REGION
;
select region,count(distinct concat(name,'-',sex,'-',age,'-',team,'-',athlete_events.NOC)) AS ATHLETE_PARTICIPANTS
FROM athlete_events
JOIN
noc_regions
ON
athlete_events.NOC=noc_regions.NOC     -- DISTINCT PLAYERS FROM EVERY REGION
WHERE SPORT='ATHLETICS'
GROUP BY REGION;

-- Listing all Olympic years and host cities.
SELECT distinct(year),city
FROM athlete_events
order by year 
;

-- Gold medals won by each country
select region,count(medal) as gold_medals_won
from athlete_events
join
noc_regions
on
athlete_events.noc=noc_regions.NOC
where medal = 'gold'
group by region;


-- athlete who won the most medals
select name,count(*) as medals
from athlete_events
where medal is not null
group by name
order by medals desc;

 -- city hosted the Olympics the most times
 select city,count(distinct year)as sports_count
 from athlete_events
group by city
order by sports_count desc
limit 5 offset 0;  

-- Listing events where women have won medals.
select event,sex,count(*)as female_counts
from athlete_events
where medal is not null and sex='F'
group by event,sex
order by  female_counts desc
; 




 












