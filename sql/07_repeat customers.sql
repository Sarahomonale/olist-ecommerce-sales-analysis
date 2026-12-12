
-- Business Question: Who are repeat customers?
-- Insight: Customers with more than 1 order are repeat buyers.
SELECT
  o.customer_id AS Customer,
  COUNT(DISTINCT o.order_id) AS TotalOrders,
ROUND(SUM(p.payment_value), 2) AS TotalPaid
FROM olist_orders o
JOIN olist_order_payments p ON o.order_id = p.order_id
WHERE o.order_status = 'delivered'
GROUP BY o.customer_id
HAVING TotalOrders > 1
ORDER BY TotalOrders DESC
LIMIT 10;