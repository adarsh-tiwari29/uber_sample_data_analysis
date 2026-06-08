CREATE DATABASE uber_db;
USE uber_db;

-- 1. Total Requests by Status
SELECT Status, COUNT(`Request id`) AS Total 
FROM uber_data 
GROUP BY Status;

-- 2. Cancellation rate at City vs Airport
SELECT `Pickup point`, COUNT(`Request id`) AS Cancellations 
FROM uber_data 
WHERE Status = 'Cancelled' 
GROUP BY `Pickup point`;

-- 3. Driver performance: How many trips each driver completed
SELECT `Driver id`, COUNT(`Request id`) AS Completed_Trips 
FROM uber_data 
WHERE Status = 'Trip Completed' AND `Driver id` IS NOT NULL 
GROUP BY `Driver id` 
ORDER BY Completed_Trips DESC;

-- 4. Cancellations during Morning hours (5 AM to 9 AM)
SELECT `Pickup point`, COUNT(`Request id`) AS Morning_Cancels 
FROM uber_data 
WHERE Status = 'Cancelled' AND `Request Hour` BETWEEN 5 AND 9 
GROUP BY `Pickup point`;

-- 5. Average duration of completed trips
SELECT AVG(`Trip Duration (mins)`) AS Avg_Time 
FROM uber_data 
WHERE Status = 'Trip Completed';

-- 6. Demand vs Gap at City Pickup
SELECT `Time Slot`, COUNT(`Request id`) AS Gap_Requests 
FROM uber_data 
WHERE `Pickup point` = 'City' AND Status != 'Trip Completed' 
GROUP BY `Time Slot`;

-- 7. Total revenue-potential lost (Trips that were 'No Cars Available')
SELECT `Pickup point`, COUNT(`Request id`) AS Lost_Trips 
FROM uber_data 
WHERE Status = 'No Cars Available' 
GROUP BY `Pickup point`;