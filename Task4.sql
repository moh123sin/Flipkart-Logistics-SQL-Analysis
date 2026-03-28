#TASK4
#top 3 warehouses by avg processing time.
SELECT
    warehouse_id,
    warehouse_name,
    average_processing_time_min
FROM warehouses
ORDER BY average_processing_time_min DESC
LIMIT 3;

#Step 2 – Total vs delayed shipments per warehouse

SELECT
    warehouse_id,
    COUNT(*) AS total_orders,
    SUM(
        CASE 
            WHEN DATEDIFF(actual_delivery_date, expected_delivery_date) > 0 
            THEN 1 ELSE 0 
        END
    ) AS delayed_orders
FROM orders
GROUP BY warehouse_id;

#Step 3 – Bottleneck warehouses (CTE)

WITH warehouse_stats AS (
    SELECT
        warehouse_id,
        warehouse_name,
        average_processing_time_min
    FROM warehouses
),
global_avg AS (
    SELECT AVG(average_processing_time_min) AS global_avg_proc_time
    FROM warehouse_stats
)
SELECT
    w.warehouse_id,
    w.warehouse_name,
    w.average_processing_time_min
FROM warehouse_stats w
CROSS JOIN global_avg g
WHERE w.average_processing_time_min > g.global_avg_proc_time;

#Step 4 – Rank warehouses by ontime delivery 
WITH warehouse_delivery AS (
    SELECT
        warehouse_id,
        COUNT(*) AS total_orders,
        SUM(
            CASE 
                WHEN DATEDIFF(actual_delivery_date, expected_delivery_date) <= 0
                THEN 1 ELSE 0 
            END
        ) AS on_time_orders
    FROM orders
    GROUP BY warehouse_id
)
SELECT
    warehouse_id,
    total_orders,
    on_time_orders,
    100.0 * on_time_orders / total_orders AS on_time_percentage,
    RANK() OVER (
        ORDER BY 100.0 * on_time_orders / total_orders DESC
    ) AS on_time_rank
FROM warehouse_delivery;



