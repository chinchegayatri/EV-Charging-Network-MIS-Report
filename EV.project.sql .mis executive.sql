CREATE DATABASE ev_charging_mis;
USE ev_charging_mis;
SELECT * FROM ev_charging_patterns LIMIT 10;

 

-- Business Question 1: "What is the overall operational performance of our EV charging network—specifically total charging sessions, 
-- total energy consumed (kWh),
--  total revenue generated, and average charging duration?"
SELECT 
    COUNT(*) AS Total_Sessions,
    ROUND(SUM(`Energy Consumed (kWh)`), 2) AS Total_Energy_kWh,
    ROUND(SUM(`Charging Cost (USD)`), 2) AS Total_Revenue_USD,
    ROUND(AVG(`Charging Duration (hours)`), 2) AS Avg_Duration_Hrs
FROM ev_charging_patterns;



-- Business Question 2: Which city hubs generate the highest revenue, 
-- energy consumption, and average ticket size?
SELECT 
    `Charging Station Location` AS City_Hub,
    COUNT(*) AS Total_Sessions,
    ROUND(SUM(`Energy Consumed (kWh)`), 2) AS Energy_Consumed_kWh,
    ROUND(SUM(`Charging Cost (USD)`), 2) AS Revenue_USD,
    ROUND(AVG(`Charging Cost (USD)`), 2) AS Avg_Ticket_Size
FROM ev_charging_patterns
GROUP BY `Charging Station Location`
ORDER BY Revenue_USD DESC;


-- Business Question 3: How do different charger types compare in charging speed, 
-- duration, and total revenue?
SELECT 
    `Charger Type`,
    COUNT(*) AS Session_Count,
    ROUND(AVG(`Charging Rate (kW)`), 2) AS Avg_Power_kW,
    ROUND(AVG(`Charging Duration (hours)`), 2) AS Avg_Charging_Hrs,
    ROUND(SUM(`Charging Cost (USD)`), 2) AS Total_Revenue_USD
FROM ev_charging_patterns
GROUP BY `Charger Type`
ORDER BY Total_Revenue_USD DESC;


-- Business Question 4: What are the peak vs. off-peak charging demand hours, 
-- and what percentage of sessions occur in each time slot?
SELECT 
    `Time of Day`,
    COUNT(*) AS Total_Sessions,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM ev_charging_patterns), 2) AS Session_Share_Pct,
    ROUND(SUM(`Charging Cost (USD)`), 2) AS Total_Revenue_USD
FROM ev_charging_patterns
GROUP BY `Time of Day`
ORDER BY Total_Sessions DESC;


-- Business Question 5: Which city hubs have the highest number of zero-energy consumption anomalies 
-- (potential charger faults or incomplete sessions)?
SELECT 
    `Charging Station Location` AS City_Hub,
    COUNT(*) AS Zero_Energy_Sessions,
    ROUND(SUM(`Charging Cost (USD)`), 2) AS Billed_Revenue_On_Zero_kWh
FROM ev_charging_patterns
WHERE `Energy Consumed (kWh)` = 0
GROUP BY `Charging Station Location`
ORDER BY Zero_Energy_Sessions DESC;

 

