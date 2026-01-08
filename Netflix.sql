create database Netflix

use netflix

select * from Netflilx

-- Netflix KPIs
select count(*) AS total_titles,count(case when type = 'Movie' then 1 end) AS total_movies,
count(case when type = 'TV Show' then 1 end) AS total_tv_shows from Netflilx

--content trends
select release_year,count(*) AS total_titles from Netflilx
group by release_year order by release_year;

-- countries
select distinct country from Netflilx 

--Rating analysis
select rating,count(*) AS total_titles from Netflilx
group by rating order by total_titles desc;


