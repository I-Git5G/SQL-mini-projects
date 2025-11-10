-- PROJECT ABOUT EVENTS AND SONGS IN A CONCERT

select * from songs;
CREATE TABLE events (
    artist VARCHAR(255),
    auth VARCHAR(50),
    firstName VARCHAR(100),
    gender CHAR(1),
    itemInSession INT,
    lastName VARCHAR(100),
    length FLOAT,
    level VARCHAR(50),
    location VARCHAR(255),
    method VARCHAR(10),
    page VARCHAR(50),
    registration BIGINT,
    sessionId INT,
    song TEXT,
    status INT,
    ts BIGINT,
    userAgent TEXT,
    userId INT
);

select * from events;
select * from songs_dataset;

select * from
events
join
songs_dataset
on 
events.song=songs_dataset.song_id;

drop table songs;

show tables;

show databases;

use new_schema;

show tables like '%songs%';

--  Counting Total Events (Song Plays)

SELECT s.title, s.artist,count(*) as total_plays
FROM events AS e
LEFT JOIN songs_dataset AS s ON e.song = s.title
WHERE e.method = 'PUT' AND e.status = '200'
GROUP BY s.title, s.artist
order by total_plays desc
LIMIT 100;

select database();

-- Finding Unique Songs Played
select distinct song 
from events
where method = 'put'and status = '200';

select distinct song from
events;

-- Top 5 Most Played Songs
select song,count(*) as most_played
from events
where method = 'put'and status = '200'
group by song
order by most_played desc;

-- Counting Events by User Gender
select gender,count(*) as user_count
from events
group by gender;


-- Average Song Duration by Artist
select artist,round(avg(duration),2)as average_duration
from songs_dataset
group by artist;

select e.artist,e.song,round(avg(duration),2)as average_duration
from events as e
join
songs_dataset as sd
on 
e.artist=sd.artist
group by e.artist,e.song;

-- Total Songs Played per User
select userid,song,count(*) as songs_played
from events
group by userid,song;

--  Top Locations by Number of Plays
select location,count(*)as num_plays
from events
group by location
order by num_plays desc;


-- Which Artist Has the Most Song Plays
select e.artist,count(*) as most_song_plays
from events as e
join
songs_dataset as sd
on
e.artist=sd.artist
where page ='nextsong'
group by e.artist
order by most_song_plays desc;


-- Average Session Length (Number of Songs per Session)
select sessionid,round(avg(iteminsession),2)as avg_session,count(*) as songs_per_session
from events
group by sessionid
order by songs_per_session desc;


-- 	Number of Songs Played Over Time (e.g., by Day)
select 
     date(from_unixtime(ts/1000)) as play_date,count(*) as num_of_songs
from events
where page ='nextsong'
group by play_date
order by num_of_songs;
























