SELECT o.order_id, o.order_status, c.customer_state
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;

-- Orders with no review
SELECT COUNT(*)
FROM orders o
LEFT JOIN order_reviews r ON o.order_id = r.order_id
WHERE r.order_id IS  NULL;

SELECT 	
	COUNT(*) 
FROM orders o 
left JOIN customers c ON o.customer_id = c.customer_id;

SELECT 	
	c.customer_state,
	COUNT(*) AS total_orders
FROM orders o 
LEFT JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY total_orders
LIMIT 5;

SELECT COUNT(*)
FROM orders o
WHERE NOT EXISTS (
  SELECT 1 FROM order_reviews r WHERE r.order_id = o.order_id
);

SELECT 	
	c.customer_state,
	COUNT(*) AS total_orders
FROM orders o 
LEFT JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY total_orders DESC
LIMIT 5;

SELECT 
	COUNT(DISTINCT customer_id)
FROM customers;

SELECT order_id, COUNT(*) AS n_reviews
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;
SELECT 
	COUNT(DISTINCT customer_id)
FROM customers;

SELECT 
	COUNT(DISTINCT customer_unique_id)
FROM customers;
SELECT 	
	o.order_id,
	COUNT(*) AS total_orders
FROM orders o 
LEFT JOIN order_reviews r ON o.order_id = r.order_id
GROUP BY order_id
HAVING COUNT(*) > 0
ORDER BY total_orders DESC
LIMIT 5;

SELECT 	
	COUNT(*) 
FROM orders o 
LEFT JOIN customers c ON o.customer_id = c.customer_id; 

SELECT 	
	c.customer_state,
	COUNT(*) AS total_orders
FROM orders o 
LEFT JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY total_orders DESC
LIMIT 5;

SELECT 
	COUNT(DISTINCT customer_id)
FROM customers; 

SELECT 
	COUNT(DISTINCT customer_unique_id)
FROM customers;

SELECT COUNT(*)
FROM orders o
LEFT JOIN order_reviews r ON o.order_id = r.order_id
WHERE r.order_id IS NULL;


SELECT
	o.order_id,
	COUNT(*)
FROM orders o
LEFT JOIN order_reviews r ON o.order_id = r.order_id
WHERE r.order_id IS NOT NULL
GROUP BY r.order_id
HAVING COUNT(*) > 1; - 547 rows returned 

SELECT COUNT(*)
FROM orders o
LEFT JOIN order_items i ON o.order_id = i.order_id; 

SELECT COUNT(*)
FROM orders o
LEFT JOIN order_items i ON o.order_id = i.order_id
WHERE i.order_id IS NULL; 

SELECT order_id, COUNT(*) AS n_reviews
FROM order_reviews
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT 
	COUNT(*)
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id
JOIN order_items t ON o.order_id = t.order_id;


SELECT 
	ROUND(AVG(r.review_score),2) AS avg_score
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id;

SELECT 
	ROUND(100.0*SUM(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN 1 ELSE 0 END)/COUNT(*),2) AS late_share
FROM orders
WHERE order_status = 'delivered';

SELECT 
	ROUND(AVG(r.review_score),2) AS avg_score
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id;
--GROUP BY o.order_id;

SELECT 
	ROUND(AVG(review_score),2) AS avg_score
FROM order_reviews;

SELECT 
	ROUND(AVG(r.review_score),2) AS avg_score
FROM orders o 
JOIN order_items t ON o.order_id = t.order_id
JOIN order_reviews r ON o.order_id = r.order_id;

SELECT
	c.customer_state,
	ROUND(SUM(t.price + t.freight_value), 0) AS revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items t ON o.order_id = t.order_id
GROUP BY c.customer_state
ORDER BY revenue DESC
LIMIT 5;

SELECT CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
            THEN 'late' ELSE 'on time' END AS delivery,
       COUNT(*) AS reviews,
       ROUND(AVG(r.review_score), 2) AS avg_score
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY delivery;

SELECT COUNT(*) FROM (
  SELECT customer_unique_id
  FROM customers
  GROUP BY customer_unique_id
  HAVING COUNT(*) > 1
);
SELECT
	c.customer_state,
	ROUND(SUM(t.price + t.freight_value), 0) AS revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items t ON o.order_id = t.order_id
GROUP BY c.customer_state
ORDER BY revenue DESC
LIMIT 5;

SELECT
	ROUND(AVG(CASE WHEN order_delivered_customer_date <= order_estimated_delivery_date THEN review_score END),2) AS ontime_late,
	ROUND(AVG(CASE WHEN order_delivered_customer_date > order_estimated_delivery_date THEN review_score END),2) AS avg_late
FROM orders o 
JOIN order_reviews r ON o.order_id = r.order_id ;

SELECT
	c.customer_state,
	ROUND(SUM(t.price + t.freight_value), 0) AS revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items t ON o.order_id = t.order_id
GROUP BY c.customer_state
ORDER BY revenue DESC
LIMIT 5;
SELECT CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
            THEN 'late' ELSE 'on time' END AS delivery,
       COUNT(*) AS reviews,
       ROUND(AVG(r.review_score), 2) AS avg_score
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY delivery;

SELECT
	c.customer_state,
	(t.price + t.freight_value) AS revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items t ON o.order_id = t.order_id
GROUP BY c.customer_state
ORDER BY revenue DESC
LIMIT 5;


SELECT 
	ROUND(AVG(r.review_score),2) AS avg_score
FROM orders o
JOIN order_reviews r ON o.order_id = r.order_id;
--GROUP BY o.order_id;

SELECT 
	ROUND(AVG(review_score),2) AS avg_score
FROM order_reviews;

SELECT 
	ROUND(AVG(r.review_score),2) AS avg_score
FROM orders o 
JOIN order_items t ON o.order_id = t.order_id
JOIN order_reviews r ON o.order_id = r.order_id;



