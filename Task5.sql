#TASK5
WITH agent_stats AS (
    SELECT
        o.route_id,
        o.agent_id,
        COUNT(*) AS total_orders,
        SUM(
            CASE 
                WHEN DATEDIFF(o.actual_delivery_date, o.expected_delivery_date) <= 0
                THEN 1 ELSE 0
            END
        ) AS on_time_orders
    FROM orders o
    GROUP BY o.route_id, o.agent_id
)
SELECT
    route_id,
    agent_id,
    total_orders,
    on_time_orders,
    100.0 * on_time_orders / total_orders AS on_time_percentage,
    RANK() OVER (
        PARTITION BY route_id
        ORDER BY 100.0 * on_time_orders / total_orders DESC
    ) AS on_time_rank_in_route
FROM agent_stats;

# find agents with on‑time % < 80%.
WITH agent_stats AS (
    SELECT
        o.agent_id,
        COUNT(*) AS total_orders,
        SUM(
            CASE 
                WHEN DATEDIFF(o.actual_delivery_date, o.expected_delivery_date) <= 0
                THEN 1 ELSE 0
            END
        ) AS on_time_orders
    FROM orders o
    GROUP BY o.agent_id
)
SELECT
    agent_id,
    total_orders,
    on_time_orders,
    100.0 * on_time_orders / total_orders AS on_time_percentage
FROM agent_stats
WHERE 100.0 * on_time_orders / total_orders < 80;

#Compare average speed of top 5 vs bottom 5 agents using subqueries.

WITH agent_stats AS (
    SELECT
        o.agent_id,
        COUNT(*) AS total_orders,
        SUM(
            CASE 
                WHEN DATEDIFF(o.actual_delivery_date, o.expected_delivery_date) <= 0
                THEN 1 ELSE 0
            END
        ) AS on_time_orders
    FROM orders o
    GROUP BY o.agent_id
),
agent_perf AS (
    SELECT
        a.agent_id,
        100.0 * a.on_time_orders / a.total_orders AS on_time_percentage,
        d.avg_speed_kmph
    FROM agent_stats a
    JOIN delivery_agents d
      ON a.agent_id = d.agent_id
)
SELECT
    (SELECT AVG(avg_speed_kmph)
     FROM agent_perf
     ORDER BY on_time_percentage DESC
     LIMIT 5) AS avg_speed_top_5,
    (SELECT AVG(avg_speed_kmph)
     FROM agent_perf
     ORDER BY on_time_percentage ASC
     LIMIT 5) AS avg_speed_bottom_5;
     
#Many agents have on‑time delivery below 80%, but when we compare the average speed of the top 5 vs bottom 5 agents, both groups have almost identical speeds (~42.85 km/h).
#This suggests that poor on‑time performance is not due to slow driving, but more likely due to factors like route assignment, timing, or coordination with warehouses and routes.
#Therefore, improvement strategies should focus on better scheduling, load balancing across agents, and optimizing problematic routes (like RT_13, RT_14, RT_05) rather than simply increasing driving speed.     



