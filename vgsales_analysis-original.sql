-- no of total rows and those with n/a values
Select count(*) as total_rows, sum(year = 'N/A') as null_years, sum(publisher = 'N/A') as null_publishers
from vgsales;

-- games with duplicates
Select name, platform, Count(*) as dupli_games
from vgsales
group by name, platform 
having count(*) > 1;

-- duplicate games and full rows
Select * from vgsales
where name in (
'Madden NFL 13', 
'Need for speed: Most Wanted',
'Sonic the Hedgedog',
'Wii de Asobu: Metroid Prime')
order by name, platform;


Delete from vgsales
where game_rank = 15002;

Set SQL_SAFE_UPDATES = 0;

-- games by platforms having n/a years
Select platform, count(*) as platform_na
from vgsales
where year = 'n/a'
group by platform
order by count(*) desc;

-- top 10 best-selling games
select name, platform, year, sum(global_sales) as sum
from vgsales
group by name, platform, year
order by sum(global_sales) desc
limit 10;

-- sales per genre
select genre, sum(global_sales) as total_globalsales
from vgsales
group by genre
order by sum(global_sales) desc;

-- sales by platform
select platform, round(sum(global_sales), 2) as platform_sum, count(*) as game_count
from vgsales
group by platform
order by round(sum(global_sales), 2) desc
limit 5;

-- Top 5 publishers
Select publisher, round(sum(global_sales), 2) as publisher_total, count(*) as game_published
from vgsales
where publisher <> 'N/A'
group by publisher
order by publisher_total desc
limit 5;

-- avg sales per publisher
Select publisher, round(sum(global_sales), 2) as publisher_total, round(sum(global_sales)/count(*), 2) as avg_publisher_total, count(*) as game_published
from vgsales
where publisher <> 'N/A'
group by publisher
order by publisher_total desc
limit 5;

-- Yearly sales trend and top 3 in sales
Select year, round(sum(global_sales), 2) as total_peryear
from vgsales
where year <> 'N/A'
group by year
order by total_peryear desc
limit 3;


-- region with the highest returns
Select round(sum(na_sales), 2) as total_na, round(sum(eu_sales), 2) as total_eu, round(sum(jp_sales), 
2) as total_jp, round(sum(other_sales), 2) as total_other
from vgsales;

