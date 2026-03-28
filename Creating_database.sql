CREATE DATABASE flipkart_logistics;
USE flipkart_logistics;

CREATE TABLE warehouses (
    warehouse_id VARCHAR(10) PRIMARY KEY,
    warehouse_name VARCHAR(100),
    city VARCHAR(50),
    processing_capacity INT,
    average_processing_time_min INT
);

CREATE TABLE routes (
    route_id VARCHAR(10) PRIMARY KEY,
    start_location VARCHAR(50),
    end_location VARCHAR(50),
    distance_km INT,
    average_travel_time_min INT,
    traffic_delay_min INT
);

CREATE TABLE delivery_agents (
    agent_id VARCHAR(10) PRIMARY KEY,
    agent_name VARCHAR(100),
    route_id VARCHAR(10),
    avg_speed_kmph DECIMAL(5,2),
    on_time_delivery_percentage DECIMAL(5,2),
    experience_years DECIMAL(4,1),
    FOREIGN KEY (route_id) REFERENCES routes(route_id)
);

CREATE TABLE orders (
    order_id VARCHAR(20) PRIMARY KEY,
    warehouse_id VARCHAR(10),
    route_id VARCHAR(10),
    agent_id VARCHAR(10),
    order_date DATE,
    expected_delivery_date DATE,
    actual_delivery_date DATE,
    status VARCHAR(20),
    order_value DECIMAL(12,2),
    FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id),
    FOREIGN KEY (route_id) REFERENCES routes(route_id),
    FOREIGN KEY (agent_id) REFERENCES delivery_agents(agent_id)
);

CREATE TABLE shipment_tracking (
    tracking_id VARCHAR(20) PRIMARY KEY,
    order_id VARCHAR(20),
    checkpoint VARCHAR(50),
    checkpoint_time DATETIME,
    delay_reason VARCHAR(50),
    delay_minutes INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);
USE flipkart_logistics;


CREATE TABLE orders_staging (
    Order_ID VARCHAR(20),
    Warehouse_ID VARCHAR(10),
    Route_ID VARCHAR(10),
    Agent_ID VARCHAR(10),
    Order_Date VARCHAR(50),
    Expected_Delivery_Date VARCHAR(50),
    Actual_Delivery_Date VARCHAR(50),
    Status VARCHAR(20),
    Order_Value DECIMAL(12,2)
);

SELECT COUNT(*) FROM orders_staging;
SELECT 
    Order_ID,
    COUNT(*) AS cnt
FROM orders_staging
GROUP BY Order_ID
HAVING COUNT(*) > 1;

CREATE TABLE warehouses_staging (
    Warehouse_ID VARCHAR(10),
    Warehouse_Name VARCHAR(100),
    City VARCHAR(50),
    Processing_Capacity INT,
    Average_Processing_Time_Min INT
);
SELECT COUNT(*) FROM warehouses_staging;

INSERT INTO warehouses (
    warehouse_id,
    warehouse_name,
    city,
    processing_capacity,
    average_processing_time_min
)
SELECT
    Warehouse_ID,
    Warehouse_Name,
    City,
    Processing_Capacity,
    Average_Processing_Time_Min
FROM warehouses_staging;

SELECT COUNT(*) FROM warehouses;








select count(*) from orders;

INSERT INTO orders (
    order_id, warehouse_id, route_id, agent_id,
    order_date, expected_delivery_date, actual_delivery_date,
    status, order_value
)
SELECT
    Order_ID,
    Warehouse_ID,
    Route_ID,
    Agent_ID,
    STR_TO_DATE(Order_Date, '%Y-%m-%d'),
    STR_TO_DATE(Expected_Delivery_Date, '%Y-%m-%d'),
    STR_TO_DATE(Actual_Delivery_Date, '%Y-%m-%d'),
    Status,
    Order_Value
FROM orders_staging;

SELECT COUNT(*) FROM orders;








