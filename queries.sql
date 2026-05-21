SELECT *
FROM public.v_incidents_basic
LIMIT 10;

PART 1 – WHEN (Time Analysis)

1.How many incidents occurred in each hour of the day?
  select count (incident_id) AS incident_count, incident_hour
  from public.v_incidents_basic 
  group by incident_hour;
2.Which hour has the highest number of incidents?
  SELECT 
    incident_hour AS hour, 
    COUNT(*) AS incident_count
  FROM public.v_incidents_basic
  GROUP BY incident_hour
  ORDER BY incident_count DESC
  LIMIT 1;

3.Which hour has the lowest number of incidents?
  SELECT 
    incident_hour AS hour, 
    COUNT(*) AS incident_count
  FROM public.v_incidents_basic
  GROUP BY incident_hour
  ORDER BY incident_count ASC
LIMIT 1;
4.How many incidents occurred on each day of the week?
  select count(*) as incident_count, day_of_week_name
  from public.v_incidents_basic
  group by day_of_week_name, day_of_week_num
  order by day_of_week_num;
 
5.Which day of the week has the highest incidents?
   select count (*)as incident_count, day_of_week_name
  from public.v_incidents_basic
  group by day_of_week_name
  order by incident_count desc limit 1;
6.How many incidents occurred each month?
  select count(*) as incident_count, extract(month from incident_date) as month
  from public.v_incidents_basic
  group by extract(month from incident_date)
  order by month;
7.Which month has the highest incidents?
   select count(*) as incident_count, extract(month from incident_date) as month
   from public.v_incidents_basic
   group by extract(month from incident_date)
   order by incident_count desc limit 1;
8.How many incidents occurred each year?
  select count(*) as incident_count, extract(year from incident_date) as year
  from public.v_incidents_basic
  group by extract(year from incident_date)
  order by year;
9.Is there an increasing or decreasing trend over years?
  #The yearly incident counts show a consistent upward trend over time. This indicates that the volume
  of dispatched police incidents has been gradually increasing year over year. The trend suggests rising service demand,
  population growth impact, improved reporting, or operational changes.#

 part 2
 WHAT Analysis Questions

10.What are the top 10 most common incident types?
   SELECT
    initial_type , count(*)
     AS incident_count
    FROM public.v_incidents_basic
    GROUP BY initial_type
    ORDER BY incident_count DESC
   LIMIT 10;

11.What is the distribution of incidents by priority level?
   select 
    count(*) as incident_type,priority
   from public.v_incidents_basic
   group by priority
   order by priority desc;
   
12.Which incident types appear most frequently for high-priority calls?
   select 
    initial_type, count(*) as incident_count,priority
	from public.v_incidents_basic
	where priority = '5'
	group by initial_type,priority
	order by incident_count desc limit 10;
	
13.What percentage of total incidents does the top 5 incident types represent?
   SELECT 
   SUM(incident_count) * 100.0 /
   (SELECT COUNT(*) FROM public.v_incidents_basic)
   AS percentage
   FROM (
   SELECT initial_type, COUNT(*) AS incident_count
   FROM public.v_incidents_basic
   GROUP BY initial_type
   ORDER BY incident_count DESC
   LIMIT 5) AS top5;
part 3 -- where

14.How many incidents occurred in each city, and which city has the highest number of incidents?
   select 
   city,count(*) as incident_count
   from public.v_incidents_basic
   where city is  not null
   group by city
   order by incident_count desc 
   limit 1;
15.How many incidents occurred in each zip code, and what are the top 10 zip codes by incident count?
   SELECT 
    zip,
    COUNT(*) AS incident_count
   FROM public.v_incidents_basic
   WHERE zip IS NOT NULL
   AND zip <> ''
   GROUP BY zip
   ORDER BY incident_count DESC
   LIMIT 10;

   