#TASK6
#list the last checkpoint and time

SELECT st.order_id,
       st.checkpoint,
       st.checkpoint_time
FROM shipment_tracking st
JOIN (
    SELECT order_id,
           MAX(checkpoint_time) AS last_checkpoint_time
    FROM shipment_tracking
    GROUP BY order_id
) t
  ON st.order_id = t.order_id
 AND st.checkpoint_time = t.last_checkpoint_time;
 
# Find the most common delay reasons (excluding None).
 
 SELECT
    delay_reason,
    COUNT(*) AS cnt
FROM shipment_tracking
WHERE delay_reason IS NOT NULL
  AND delay_reason <> 'None'
GROUP BY delay_reason
ORDER BY cnt DESC;

# Orders with > 2 delayed checkpoints

SELECT
    order_id,
    COUNT(*) AS delayed_checkpoints
FROM shipment_tracking
WHERE delay_minutes > 0
GROUP BY order_id
HAVING COUNT(*) > 2;



