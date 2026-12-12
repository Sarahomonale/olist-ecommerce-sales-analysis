-- Revenue by category ;
SELECT 
t.product_category_name_english AS category,
COUNT(*) AS totalitems,
ROUND(SUM(i.price), 2) AS TotalRevenue,
ROUND(AVG(i.price),2) AS Avgprice
FROM olist_orders o
JOIN olist_order_items i
ON o.order_id = i.order_id
JOIN olist_products p
ON i.product_id = p.product_id
JOIN product_category_name_translation t
ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY t.product_category_name_english
ORDER BY TotalRevenue DESC
lIMIT 10;

-- Having -only big categories;
SELECT 
t.product_category_name_english AS category,
COUNT(*) AS Totalitems,
ROUND(SUM(i.price),2) AS TotalRevenue
FROM olist_orders o
JOIN olist_order_items i
ON o.order_id = i.order_id
JOIN olist_products p
ON i.product_id = p.product_id
JOIN product_category_name_translation t
ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY t.product_category_name_english
HAVING TotalRevenue > 500000
ORDER BY TotalRevenue DESC
LIMIT 10;

-- Average price by category - expensive vs cheap;
SELECT 
t.product_category_name_english AS category,
COUNT(*) AS Totalitems,
ROUND(AVG(i.price),2) AS TotalRevenue,
ROUND(SUM(i.price),2) AS TotalRevenue
FROM olist_orders o
JOIN olist_order_items i
ON o.order_id = i.order_id
JOIN olist_products p
ON i.product_id = p.product_id
JOIN product_category_name_translation t
ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY t.product_category_name_english
HAVING TotalRevenue > 1000
ORDER BY TotalRevenue DESC
LIMIT 10;










