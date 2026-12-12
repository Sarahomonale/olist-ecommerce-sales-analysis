USE olist_db;

-- Average payment per state;
SELECT
  c.customer_state AS State,
  ROUND(AVG(p.payment_value), 2) AS AvgPayment
FROM olist_orders o
JOIN olist_customers c ON o.customer_id = c.customer_id
JOIN olist_order_payments p ON o.order_id = p.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY AvgPayment DESC;



-- Products sold by each seller ;
SELECT
  i.seller_id AS Seller,
  COUNT(*) AS TotalItemsSold
FROM olist_orders o
JOIN olist_order_items i ON o.order_id = i.order_id
WHERE o.order_status = 'delivered'
GROUP BY i.seller_id
ORDER BY TotalItemsSold DESC
LIMIT 10;

-- Top customers ;
SELECT
  o.customer_id AS Customer,
  ROUND(SUM(p.payment_value), 2) AS TotalPaid
FROM olist_orders o
JOIN olist_order_payments p ON o.order_id = p.order_id
WHERE o.order_status = 'delivered'
GROUP BY o.customer_id
ORDER BY TotalPaid DESC
LIMIT 10;


-- CTE-category/revenue;
WITH CategoryRevenue AS (
  SELECT
    t.product_category_name_english AS Category,
    ROUND(SUM(i.price), 2) AS TotalRevenue
  FROM olist_orders o
  JOIN olist_order_items i ON o.order_id = i.order_id
  JOIN olist_products p ON i.product_id = p.product_id
  JOIN product_category_name_translation t 
    ON p.product_category_name = t.product_category_name
  WHERE o.order_status = 'delivered'
  GROUP BY t.product_category_name_english
)
SELECT Category, TotalRevenue
FROM CategoryRevenue
WHERE TotalRevenue > 500000
ORDER BY TotalRevenue DESC;

-- VIEW - Save it
CREATE OR REPLACE VIEW v_TopCategories AS
SELECT
  t.product_category_name_english AS Category,
  ROUND(SUM(i.price), 2) AS TotalRevenue
FROM olist_orders o
JOIN olist_order_items i ON o.order_id = i.order_id
JOIN olist_products p ON i.product_id = p.product_id
JOIN product_category_name_translation t 
  ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY t.product_category_name_english;