SELECT *
FROM olist_customers;

SELECT *
FROM olist_order_items;

SELECT *
FROM olist_order_payments;

SELECT *
FROM olist_orders;

SELECT *
FROM olist_products;

SELECT *
FROM olist_sellers;

SELECT *
FROM product_category_name_translation;

USE olist_db;

-- How many orders are delivered vs cancelled vs other?
SELECT order_status, COUNT(*) AS Total
FROM olist_orders
GROUP BY order_status;

-- How many orders have NULL delivered date? (Should be cancelled + in progress)
SELECT COUNT(*) AS NullDelivered
FROM olist_orders
WHERE order_delivered_customer_date IS NULL;

-- Any negative price? (Should be 0)
SELECT COUNT(*) AS NegativePrice
FROM olist_order_items
WHERE price < 0;





