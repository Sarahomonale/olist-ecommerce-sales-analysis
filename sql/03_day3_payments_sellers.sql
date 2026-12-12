USE olist_db;


-- Total freight per seller;
SELECT
i.seller_id AS Seller,
COUNT(*) AS TotalItems,
ROUND(SUM(i.freight_value), 2) AS Totalfreight,
ROUND(AVG(i.freight_value), 2) AS Avgfreightperitem
FROM olist_orders o
JOIN olist_order_items i ON o.order_id= i.order_id
WHERE o.order_status = 'delivered'
GROUP BY i.seller_id
ORDER BY Totalfreight DESC
LIMIT 10;

-- Count orders per payment type;
SELECT
p.payment_type As PaymentType,
COUNT(DISTINCT p.order_id) AS TotalOrders,
COUNT(*) AS TotalPaymentRows
FROM olist_order_payments p
JOIN olist_orders o 
ON p.order_id = o.order_id
WHERE o.order_status ='delivered'
GROUP BY p.payment_type
ORDER BY TotalOrders DESC;

-- Which Payment Method Generates Highest Total Value ? - Where is the money?
SELECT
p.payment_type As PaymentType,
COUNT(DISTINCT p.order_id) AS TotalOrders,
ROUND(SUM(p.payment_value), 2) AS TotalPaymentValue,
ROUND(AVG(p.payment_value), 2) AS AvgPaymentValue
FROM olist_order_payments p
JOIN olist_orders o 
ON p.order_id = o.order_id
WHERE o.order_status ='delivered'
GROUP BY p.payment_type
ORDER BY TotalOrders DESC
LIMIT 1;


-- Which seller has the highest sales ? - who is the best seller?
SELECT
i.seller_id AS seller,
COUNT(*) TotalItems,
COUNT(DISTINCT o.order_id) AS TotalOrders,
ROUND(SUM(i.price), 2) AS TotalRevenue
FROM olist_orders o
JOIN olist_order_items i
 ON o.order_id= i.order_id
WHERE o.order_status = 'delivered'
GROUP BY i.seller_id
ORDER BY TotalRevenue DESC
Limit 1;



