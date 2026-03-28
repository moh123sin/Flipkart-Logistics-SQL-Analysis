#TASK 3
#Step 1: Per route metrics
SELECT
    o.route_id,
    AVG(DATEDIFF(o.actual_delivery_date, o.order_date)) AS avg_delivery_time_days,
    AVG(DATEDIFF(o.actual_delivery_date, o.expected_delivery_date)) AS avg_delay_days,
    AVG(r.traffic_delay_min) AS avg_traffic_delay_min,
    r.distance_km,
    r.average_travel_time_min,
    r.distance_km / r.average_travel_time_min AS distance_time_efficiency
FROM orders o
JOIN routes r ON o.route_id = r.route_id
GROUP BY
    o.route_id,
    r.distance_km,
    r.average_travel_time_min;

##Worst 3 routes by efficiency
SELECT
    route_id,
    avg_delivery_time_days,
    avg_delay_days,
    avg_traffic_delay_min,
    distance_km,
    average_travel_time_min,
    distance_time_efficiency
FROM (
SELECT
    o.route_id,
    AVG(DATEDIFF(o.actual_delivery_date, o.order_date)) AS avg_delivery_time_days,
    AVG(DATEDIFF(o.actual_delivery_date, o.expected_delivery_date)) AS avg_delay_days,
    AVG(r.traffic_delay_min) AS avg_traffic_delay_min,
    r.distance_km,
    r.average_travel_time_min,
    r.distance_km / r.average_travel_time_min AS distance_time_efficiency
FROM orders o
JOIN routes r ON o.route_id = r.route_id
GROUP BY
    o.route_id,
    r.distance_km,
    r.average_travel_time_min
) AS route_metrics
ORDER BY distance_time_efficiency ASC
LIMIT 3;

#routes with >20% delayed shipments.

SELECT
    route_id,
    COUNT(*) AS total_orders,
    SUM(CASE 
            WHEN DATEDIFF(actual_delivery_date, expected_delivery_date) > 0 
            THEN 1 ELSE 0 
        END) AS delayed_orders,
    100.0 * SUM(CASE 
                    WHEN DATEDIFF(actual_delivery_date, expected_delivery_date) > 0 
                    THEN 1 ELSE 0 
                END) / COUNT(*) AS delay_percentage
FROM orders
GROUP BY route_id
HAVING delay_percentage > 20;

#RT_13 – First priority for optimization

#Reason: Worst distance‑to‑time efficiency and highest delay percentage (more than half the orders are delayed).
#RT_14 – Second priority
#Reason: Very poor efficiency and high delay percentage (over 30% delayed).
#RT_05 – Third priority
#Reason: Delay percentage around 40%, so many customers on this route experience delays even if efficiency is not the absolute worst.


