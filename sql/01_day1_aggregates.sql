USE olist_db;

-- Total revenue - SUM - only delivered, remember cleaning;
SELECT 
SUM(i.price) AS Total_Revenue
FROM olist_orders o
JOIN olist_order_items i
ON o.order_id = i.order_id
WHERE o.order_status = 'delivered';

-- Average order price --AVG;

SELECT ROUND(AVG(i.price),2) AS Avg_price
FROM olist_order_items i;

-- Highest single sale- MAX;
SELECT MAX(price) AS Highest_price
FROM olist_order_items;

-- Lowest single sale- MIN;
SELECT MIN(price) AS Lowest_price
FROM olist_order_items;

-- Total, Avg, Max, Min;

SELECT 
COUNT(*) AS TotalItems,
ROUND(SUM(price),2) AS Avg_price,
ROUND(AVG(price),2) AS Avg_price,
 MAX(price) AS Highest_price,
  MIN(price) AS Lowest_price
FROM olist_order_items;