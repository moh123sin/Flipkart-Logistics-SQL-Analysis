SELECT *
FROM routes
WHERE traffic_delay_min IS NULL;

DELETE 
FROM routes
WHERE route_id IS NULL
  AND start_location IS NULL
  AND end_location IS NULL
  AND distance_km IS NULL
  AND average_travel_time_min IS NULL
  AND traffic_delay_min IS NULL;
  
  SELECT *
FROM routes
WHERE traffic_delay_min IS NULL;

SELECT route_id, start_location, end_location, distance_km,
       average_travel_time_min, traffic_delay_min
FROM routes;

DELETE FROM routes
WHERE route_id IS NULL;

SELECT *
FROM routes
WHERE traffic_delay_min IS NULL;

SELECT 
    order_id,
    order_date,
    actual_delivery_date
FROM orders
WHERE actual_delivery_date < order_date;

SELECT 
    COUNT(*) AS null_delay_count
FROM routes
WHERE traffic_delay_min IS NULL;





