

-- Business Question: Which product category generates the highest revenue?
-- Insight: Health & Beauty and Bed Bath Table are top categories.
SELECT
t.product_category_name_english AS Category,
  COUNT(*) AS TotalItems,
  ROUND(SUM(i.price), 2) AS TotalRevenue
FROM olist_orders o
JOIN olist_order_items i ON o.order_id = i.order_id
JOIN olist_products p ON i.product_id = p.product_id
JOIN product_category_name_translation t
  ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY t.product_category_name_english
ORDER BY TotalRevenue DESC
LIMIT 10;


