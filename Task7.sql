#Task7
SELECT
    r.start_location,
    AVG(DATEDIFF(o.actual_delivery_date, o.expected_delivery_date)) AS avg_delay_days
FROM orders o
JOIN routes r
  ON o.route_id = r.route_id
GROUP BY r.start_location;
#“Ahmedabad has the highest average delivery delay (~0.61 days), making it the top-priority region for delay reduction.”


#On-time delivery % (overall)

SELECT
    COUNT(*) AS total_deliveries,
    SUM(
        CASE
            WHEN DATEDIFF(actual_delivery_date, expected_delivery_date) <= 0
            THEN 1 ELSE 0
        END
    ) AS on_time_deliveries,
    100.0 * SUM(
        CASE
            WHEN DATEDIFF(actual_delivery_date, expected_delivery_date) <= 0
            THEN 1 ELSE 0
        END
    ) / COUNT(*) AS on_time_percentage
FROM orders;

#That means about 73 out of 100 orders are delivered on or before the expected date; ~27% are late.

# Average Traffic Delay per Route

SELECT
    route_id,
    AVG(traffic_delay_min) AS avg_traffic_delay_min
FROM routes
GROUP BY route_id
ORDER BY avg_traffic_delay_min DESC;



