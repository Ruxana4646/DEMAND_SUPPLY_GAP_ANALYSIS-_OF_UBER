use projects;
show tables;
describe request_data;
select * from request_data limit 20;


SHOW COLUMNS FROM request_data;

#1. TOTAL REQUESTS BY PICKUP POINTS;
SELECT `Pickup point`,count(*) as Total_Requests 
from request_data
group by `Pickup point`;

#2. STATUS DISTRIBUTION
SELECT Status,count(*) as count 
from request_data 
group by Status;

#3.PICKUP POINT V/S STATUS OF REQUEST
SELECT `Pickup point`,Status, count(*) as count
from request_data 
group by `Pickup point`, Status
order by `Pickup point`;

#4. FULLFILLMENT RATE BY PICKUP POINT
SELECT `Pickup point`,
SUM(CASE WHEN Status="Trip Completed" then 1 else 0 end)*100.0/ count(*) As fullfillment_rate
from request_data
group by `Pickup point`; 

#5. DEMAND BY HOUR (PEAK IDENTIFICATION)
SELECT
  HOUR(`Request timestamp`) AS request_hour,
  COUNT(*) AS total_requests
FROM request_data
GROUP BY request_hour
ORDER BY request_hour;

#6.PEAK V/S NORMAL TIME COMPARISON
SELECT
    'Time classification ',
    COUNT(*) AS total_requests,
    SUM(CASE WHEN status = 'Trip Completed' THEN 1 ELSE 0 END) AS completed,
    SUM(CASE WHEN status != 'Trip Completed' THEN 1 ELSE 0 END) AS unfulfilled
FROM request_data
GROUP BY 'Time classification ';

# 7.CANCELLATION HOTSPOTS
select HOUR(`Request timestamp`) AS request_hour, `Pickup point`, COUNT(*) AS cancellations
FROM request_data
WHERE status = 'Cancelled'
GROUP BY  request_hour, `Pickup point`
ORDER BY cancellations DESC;

# 8.DRIVER AVAILABILITY V/S DEMAND
select HOUR(`Request timestamp`) AS request_hour,COUNT(distinct' Driver id') AS active_drivers
FROM request_data
GROUP BY request_hour
ORDER BY request_hour;

select HOUR(`Request timestamp`) AS request_hour,COUNT('Request id') AS Demand
FROM request_data
GROUP BY request_hour
ORDER BY request_hour;







