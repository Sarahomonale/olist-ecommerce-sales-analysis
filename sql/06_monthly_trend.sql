
-- Business Question: How does revenue change month by month?
SELECT
DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS Month,
  COUNT(DISTINCT o.order_id) AS TotalOrders,
  ROUND(SUM(i.price), 2) AS TotalRevenue
FROM olist_orders o
JOIN olist_order_items i ON o.order_id = i.order_id
WHERE o.order_status = 'delivered'
GROUP BY DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m')
ORDER BY Month;
