#TASK2
#“Calculate delivery delay (in days) for each order.”

SELECT
    order_id,
    warehouse_id,
    route_id,
    expected_delivery_date,
    actual_delivery_date,
    DATEDIFF(actual_delivery_date, expected_delivery_date) AS delay_days
FROM orders;

# Top 10 delayed routes by average delay
SELECT
    route_id,
    AVG(DATEDIFF(actual_delivery_date, expected_delivery_date)) AS avg_delay_days
FROM orders
GROUP BY route_id
ORDER BY avg_delay_days DESC
LIMIT 10;

#Rank orders by delay within each warehouse window function

SELECT
    warehouse_id,
    order_id,
    expected_delivery_date,
    actual_delivery_date,
    DATEDIFF(actual_delivery_date, expected_delivery_date) AS delay_days,
    RANK() OVER (
        PARTITION BY warehouse_id
        ORDER BY DATEDIFF(actual_delivery_date, expected_delivery_date) DESC
    ) AS delay_rank_in_warehouse
FROM orders;


